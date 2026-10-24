import Toybox.Application;
import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

class StartTrainerApp extends Application.AppBase {
    var mView as StartTrainerView?;

    function initialize() {
        AppBase.initialize();
    }

    function getInitialView() as [WatchUi.Views] or [WatchUi.Views, WatchUi.InputDelegates] {
        mView = new StartTrainerView();
        return [
            mView as StartTrainerView,
            new StartTrainerDelegate(mView as StartTrainerView)
        ];
    }
}

class StartTrainerDelegate extends WatchUi.InputDelegate {
    var mView as StartTrainerView;

    function initialize(view as StartTrainerView) {
        InputDelegate.initialize();
        mView = view;
    }

    function onKey(keyEvent as WatchUi.KeyEvent) as Boolean {
        System.println(
            "StartTrainer: onKey key=" + keyEvent.getKey().toString()
        );
        if (keyEvent.getKey() == WatchUi.KEY_ENTER) {
            System.println("StartTrainer: Select pressed; requesting round");
            mView.startSession();
            return true;
        }
        return false;
    }

    function onTap(clickEvent as WatchUi.ClickEvent) as Boolean {
        var coordinates = clickEvent.getCoordinates();
        System.println(
            "StartTrainer: tap type=" + clickEvent.getType().toString() +
            " x=" + coordinates[0].toString() +
            " y=" + coordinates[1].toString()
        );
        mView.startSession();
        return true;
    }
}
