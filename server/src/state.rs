use crate::{
    data::DataIndex,
    game::Game,
    protocol::{Message, PacketC, PacketS, PlayerID},
};
use anyhow::{anyhow, Result};
use clap::Parser;
use log::debug;
use tokio::sync::broadcast::Sender;

pub struct State {
    index: DataIndex,
    tx: Sender<PacketC>,
    pub game: Game,
}

#[derive(Parser)]
#[clap(multicall = true)]
enum Command {
    Start {
        #[arg(default_value = "small-default-default")]
        spec: String,
    },
    Effect {
        name: String,
    },
    End,
}

impl State {
    pub fn new(tx: Sender<PacketC>) -> Result<Self> {
        let mut index = DataIndex::default();
        index.reload()?;

        let mut game = Game::new();
        game.load(index.generate("lobby-none-none".to_string())?);

        Ok(Self { game, index, tx })
    }

    pub async fn tick(&mut self, dt: f32) {
        self.game.tick(dt);
        while let Some(p) = self.game.packet_out() {
            debug!("-> {p:?}");
            let _ = self.tx.send(p);
        }
    }
    pub async fn packet_in(&mut self, player: PlayerID, packet: PacketS) -> Result<()> {
        match &packet {
            PacketS::Communicate {
                message: Some(Message::Text(text)),
                persist: false,
            } if let Some(command) = text.strip_prefix("/") => {
                self.handle_command(
                    player,
                    Command::try_parse_from(
                        shlex::split(command)
                            .ok_or(anyhow!("quoting invalid"))?
                            .into_iter(),
                    )?,
                )
                .await?;
                return Ok(());
            }
            _ => (),
        }
        self.game.packet_in(player, packet)?;
        Ok(())
    }

    async fn handle_command(&mut self, player: PlayerID, command: Command) -> Result<()> {
        match command {
            Command::Start { spec } => {
                let data = self.index.generate(spec)?;
                self.game.load(data);
            }
            Command::End => {
                self.game
                    .load(self.index.generate("lobby-none-none".to_string())?);
            }
            Command::Effect { name } => {
                self.tx
                    .send(PacketC::Communicate {
                        player,
                        message: Some(Message::Effect(name)),
                        persist: false,
                    })
                    .ok();
            }
        }
        Ok(())
    }
}
