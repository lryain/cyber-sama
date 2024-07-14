pub struct Network {}

impl Network {
    pub fn connect(addr: &str) {
        let (sock, resp) = tungstenite::connect(addr).unwrap();
    }
}
