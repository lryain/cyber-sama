use crate::ui::Ui;

#[derive(Default)]
pub struct Settings {}

impl Settings {
    pub fn draw(&mut self, ui: &mut Ui) -> bool {
        ui.text("Settings placeholder");
        return ui.button(80., "Back");
    }
}
