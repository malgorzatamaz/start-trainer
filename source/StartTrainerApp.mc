import Toybox.Application;
import Toybox.Lang;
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
        if (keyEvent.getKey() == WatchUi.KEY_ENTER) {
            mView.startSession();
            return true;
        }
        return false;
    }

    function onTap(clickEvent as WatchUi.ClickEvent) as Boolean {
        mView.startSession();
        return true;
    }
}
