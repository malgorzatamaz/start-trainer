# Start Trainer

A Garmin Connect IQ data field for competition-start practice. Add it to a
running activity data screen and start the round using the on-screen button or
the watch's Select button. The screen is red while waiting, then turns green
and plays a two-tone whistle-like cue at a randomly chosen second from 1
through 29. The round ends after 30 seconds. Press Start to run another round.
The field redraws during the activity's regular data updates.

The round uses the app's monotonic timer and advances during the activity's
regular data-field updates; it does not start or save the activity recording.
Start a recording and display this field on an activity data screen before
using it. It targets touchscreen Connect IQ models listed in `manifest.xml`.
The screen elements and ready/waiting/go/finished state layouts are defined in
`resources/layouts/layout.xml`; the field switches layouts during its regular
data computation rather than drawing elements directly.
To build, open this folder as a Connect IQ project in Visual Studio Code with
the Garmin Connect IQ SDK extension installed, or use the SDK's `monkeyc`
compiler and the appropriate device definition.

To give the field the largest available activity-screen area on a fēnix 8,
edit the activity's data screens on the watch: hold MENU, open Activities &
Apps, select the activity, open its Settings, then Data Screens. Select or add
a screen, set its Layout to one field, and choose Start Trainer as that
field. The app cannot change the activity layout itself; Garmin assigns the
field's drawing area based on this watch setting.

The manifest's device list covers the touchscreen device profiles installed
with this SDK. Additional models can be added after their profiles are
installed through the Connect IQ SDK Manager.
