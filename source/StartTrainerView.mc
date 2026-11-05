import Toybox.Activity;
import Toybox.Attention;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Toybox.WatchUi;

class StartTrainerView extends WatchUi.DataField {
    const SIGNAL_WINDOW_SECONDS = 20;
    const MIN_SIGNAL_SECONDS = 5;
    const GO_SECONDS = 5;

    var mRoundStartTime as Number? = null;
    var mSignalTime as Number? = null;
    var mSignalSecond as Number = 0;
    var mSignalPlayed as Boolean = false;
    var mState as String = "ready";
    var mHeadline as String = "READY";
    var mButtonLabel as String = "START";
    var mBackgroundColor as Number = Graphics.COLOR_RED;

    function initialize() {
        DataField.initialize();
        Math.srand(System.getTimer());
    }

    function startSession() as Void {
        mRoundStartTime = System.getTimer();
        mSignalSecond = (Math.rand() %
            (SIGNAL_WINDOW_SECONDS - MIN_SIGNAL_SECONDS)) +
            MIN_SIGNAL_SECONDS;
        mSignalTime = null;
        mSignalPlayed = false;
        mState = "waiting";
    }

    function compute(info as Activity.Info) as Void {
        updateRoundState();
        updateDisplayState();
    }

    function updateRoundState() as Void {
        if (mRoundStartTime == null ||
            mState.equals("finished")) {
            return;
        }

        var roundStartTime = mRoundStartTime as Number;
        var currentTime = System.getTimer();
        var elapsedSeconds = (currentTime - roundStartTime) / 1000;

        if (elapsedSeconds < mSignalSecond) {
            mState = "waiting";
        } else if (!mSignalPlayed) {
            mState = "go";
            mSignalPlayed = true;
            mSignalTime = currentTime;
            playStartCue();
        } else if (mSignalTime != null &&
            currentTime - (mSignalTime as Number) >= (GO_SECONDS * 1000)) {
            mState = "finished";
        } else {
            mState = "go";
        }
    }

    function playStartCue() as Void {
        if (Attention has :playTone) {
            // if (Attention has :ToneProfile) {
            //     Attention.playTone({
            //         :toneProfile => [
            //             new Attention.ToneProfile(2000, 1000)
            //         ],
            //         :repeatCount => 1
            //     });
            // }
            // else{
                Attention.playTone(Attention.TONE_LOUD_BEEP);
            // }
        }

        if (Attention has :vibrate && Attention has :VibeProfile) {
            Attention.vibrate([
                new Attention.VibeProfile(1000, 1000)
            ]);
        }
    }

    function updateDisplayState() as Void {
        mHeadline = "READY";
        mButtonLabel = "TAP ANYWHERE\nTO START";
        mBackgroundColor = Graphics.COLOR_RED;

        if (mState.equals("waiting")) {
            mHeadline = "SET...";
            mButtonLabel = "TAP TO\nRESTART";
            mBackgroundColor = Graphics.COLOR_RED;
        } else if (mState.equals("go")) {
            mHeadline = "GO!";
            mButtonLabel = "TAP TO\nRESTART";
            mBackgroundColor = Graphics.COLOR_GREEN;
        } else if (mState.equals("finished")) {
            mHeadline = "READY";
            mButtonLabel = "TAP ANYWHERE\nTO START";
            mBackgroundColor = Graphics.COLOR_RED;
        }
    }

    function onUpdate(dc as Dc) as Void {
        View.onUpdate(dc);
        var width = dc.getWidth();
        var height = dc.getHeight();
        var centerX = width / 2;
        var centerY = height / 2;

        dc.setColor(Graphics.COLOR_WHITE, mBackgroundColor);
        dc.clear();
        dc.setColor(Graphics.COLOR_WHITE, mBackgroundColor);
        dc.drawText(
            centerX,
            centerY,
            Graphics.FONT_MEDIUM,
            mHeadline + "\n \n" + mButtonLabel,
            Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER
        );
    }
}
