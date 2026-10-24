import Toybox.Activity;
import Toybox.Attention;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Toybox.WatchUi;

class StartTrainerView extends WatchUi.DataField {
    const SESSION_SECONDS = 30;

    var mRoundStartTime as Number? = null;
    var mElapsedSeconds as Number = 0;
    var mSignalSecond as Number = 0;
    var mSignalPlayed as Boolean = false;
    var mState as String = "ready";
    var mCurrentLayout as String? = null;
    var mReadyLayout as Array<WatchUi.Drawable>? = null;
    var mWaitingLayout as Array<WatchUi.Drawable>? = null;
    var mGoLayout as Array<WatchUi.Drawable>? = null;
    var mFinishedLayout as Array<WatchUi.Drawable>? = null;

    function initialize() {
        DataField.initialize();
        Math.srand(System.getTimer());
    }

    function startSession() as Void {
        System.println("StartTrainer: startSession requested");
        mRoundStartTime = System.getTimer();
        mSignalSecond = (Math.rand() % (SESSION_SECONDS - 1)) + 1;
        mElapsedSeconds = 0;
        mSignalPlayed = false;
        mState = "waiting";
        System.println(
            "StartTrainer: round started signalSecond=" +
            mSignalSecond.toString()
        );
    }

    function compute(info as Activity.Info) as Void {
        updateRoundState();
        updateLayout();
    }

    function onLayout(dc as Dc) as Void {
        mReadyLayout = $.Rez.Layouts.ReadyLayout(dc);
        mWaitingLayout = $.Rez.Layouts.WaitingLayout(dc);
        mGoLayout = $.Rez.Layouts.GoLayout(dc);
        mFinishedLayout = $.Rez.Layouts.FinishedLayout(dc);

        mCurrentLayout = null;
        updateLayout();
    }

    function updateLayout() as Void {
        if (mCurrentLayout == mState) {
            return;
        }

        var layout = mReadyLayout;
        if (mState == "waiting") {
            layout = mWaitingLayout;
        } else if (mState == "go") {
            layout = mGoLayout;
        } else if (mState == "finished") {
            layout = mFinishedLayout;
        }

        if (layout != null) {
            setLayout(layout);
            mCurrentLayout = mState;
        }
    }

    function updateRoundState() as Void {
        if (mRoundStartTime == null ||
            mState == "ready" ||
            mState == "finished") {
            return;
        }

        var roundStartTime = mRoundStartTime as Number;
        mElapsedSeconds = (System.getTimer() - roundStartTime) / 1000;

        var signalReached = mElapsedSeconds >= mSignalSecond;
        var beforeDeadline = mElapsedSeconds < SESSION_SECONDS;
        if (!beforeDeadline) {
            mState = "finished";
            System.println("StartTrainer: state=finished");
        } else if (signalReached) {
            mState = "go";
            if (!mSignalPlayed) {
                mSignalPlayed = true;
                System.println(
                    "StartTrainer: state=go elapsedSeconds=" +
                    mElapsedSeconds.toString()
                );
                Attention.playTone({
                    :toneProfile => [
                        new Attention.ToneProfile(2200, 1000)
                    ],
                    :repeatCount => 1
                });
            }
        } else {
            mState = "waiting";
        }
    }

    function onUpdate(dc as Dc) as Void {
        View.onUpdate(dc);
    }
}
