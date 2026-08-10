use chrono::{Datelike, Local, TimeZone, Timelike, Utc};

pub fn format(milliseconds: u64) -> String {
    let dt = Utc
        .timestamp_opt((milliseconds as i64) / 1000, 0)
        .unwrap()
        .with_timezone(&Local);
    format!(
        "{:02}:{:02} | {:2} {} {}",
        dt.hour(),
        dt.minute(),
        dt.day(),
        crate::lang::DATE_MONTHS[dt.month0() as usize],
        dt.year()
    )
}
