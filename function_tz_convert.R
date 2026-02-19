# install.packages("lubridate")  # if needed
library(lubridate)

# Convert a date-time from one time zone to another using IANA tz names
convert_tz <- function(dt, from_tz, to_tz) {
    # Coerce to POSIXct
    dt <- as.POSIXct(dt, tz = from_tz)
    # If dt has no tz set, assign source tz (no clock-time shift, just tag)
    if (is.na(tz(dt)) || tz(dt) == "") {
        dt <- force_tz(dt, tzone = from_tz)
    }
    # Convert to destination tz (clock-time adjusts)
    with_tz(dt, tzone = to_tz)
}

convert_tz("2026-02-26 14:30:00", "Australia/Melbourne","Asia/Yangon")
