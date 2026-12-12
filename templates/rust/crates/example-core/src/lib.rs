//! Domain types and logic. Pure: no I/O, no async runtime.

pub fn greeting(name: &str) -> String {
    format!("hello, {name}")
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn greets_by_name() {
        assert_eq!(greeting("piper"), "hello, piper");
    }
}
