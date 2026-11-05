# Start Trainer

A Garmin Connect IQ data field for competition-start practice. Add it to a
running activity data screen and start the round using the on-screen button or
the watch's Select button. The screen is red while waiting for a randomly
chosen 5 to 6 seconds, then turns green for 5 seconds. At the start of the
green phase, the field plays a tone and vibrates briefly when the device
supports those features. Press Select or tap the screen to start another
round. The field redraws during the activity's regular data updates.

The round uses the app's monotonic timer and advances during the activity's
regular data-field updates; it does not start or save the activity recording.
Start a recording and display this field on an activity data screen before
using it. It targets touchscreen Connect IQ models listed in `manifest.xml`.
The field draws its status, button, and state color during Garmin's normal
data-field rendering callback. It does not use WatchUi layouts, which are not
supported for this data-field rendering path.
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
