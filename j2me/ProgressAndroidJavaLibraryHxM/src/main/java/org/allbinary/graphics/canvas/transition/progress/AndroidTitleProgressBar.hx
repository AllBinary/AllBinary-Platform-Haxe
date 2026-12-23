/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
package org.allbinary.graphics.canvas.transition.progress;

import javax.microedition.lcdui.Graphics;
import org.allbinary.android.activity.NullProgressActivity;
import org.allbinary.android.activity.ProgressActivityInterface;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;

@:allow(org.allbinary.graphics.canvas.transition.progress) class AndroidTitleProgressBar extends ProgressCanvas {
    private var showTitleProgressBarRunnable : ATPB_ShowTitleProgressBarRunnabl_14p40qh;
    private var dismissTitleProgressBarRunnable : ATPB_DismissTitleProgressBarRunn_0y7pj0u;
    private var progressDialogPortionSetProgressRunnable : ATPB_TitleProgressBarPortionSetP_1wrmela;
    private var progressDialogSetProgressRunnable : ATPB_TitleProgressBarSetProgress_1ws28sg;
    private var progressActivity : ProgressActivityInterface;
    private var portion : Int;
    public function new(title : String, backgroundBasicColor : BasicColor, foregroundBasicColor : BasicColor) {
        super(title, backgroundBasicColor, foregroundBasicColor);
        this.showTitleProgressBarRunnable = new ATPB_ShowTitleProgressBarRunnabl_14p40qh(this, this);
        this.dismissTitleProgressBarRunnable = new ATPB_DismissTitleProgressBarRunn_0y7pj0u(this, this);
        this.progressDialogPortionSetProgressRunnable = new ATPB_TitleProgressBarPortionSetP_1wrmela(this, this);
        this.progressDialogSetProgressRunnable = new ATPB_TitleProgressBarSetProgress_1ws28sg(this, this);
        this.progressActivity = NullProgressActivity.NULL_PROGRESS_ACTIVITY;
        this.portion = 0;
    }

    public override function init(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], ProgressActivityInterface))) {
            this.init_ProgressActivityInterface(args[0]);
            return null;
        }
        return super.init(...args);
    }

    public function init_ProgressActivityInterface(activity : ProgressActivityInterface) : Void {
        this.progressActivity = activity;
    }

    public function isInitialized() : Bool {
        if (this.progressActivity != NullProgressActivity.NULL_PROGRESS_ACTIVITY) {
            return true;
        } else {
            return false;
        }
    }

    public override function start() : Void {
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.START_METHOD_NAME);
            super.start();
            this.progressActivity.runOnUiThread(this.showTitleProgressBarRunnable);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.START_METHOD_NAME, e);
        }
    }

    public override function end() : Void {
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME);
            this.progressActivity.runOnUiThread(this.dismissTitleProgressBarRunnable);
            super.end();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.END_METHOD_NAME, e);
        }
    }

    public override function addPortion(value : Int, text : String, index : Int) : Void {
        try {
            super.addPortion(value, text, index);
            this.portion = value;
            this.progressActivity.runOnUiThread(this.progressDialogPortionSetProgressRunnable);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e);
        }
    }

    public override function addNormalPortion(value : Int, text : String) : Void {
        try {
            super.addNormalPortion(value, text);
            this.portion = value;
            this.progressActivity.runOnUiThread(this.progressDialogPortionSetProgressRunnable);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e);
        }
    }

    public override function setValue(value : Int) : Void {
        try {
            super.setValue(value);
            this.progressActivity.runOnUiThread(this.progressDialogSetProgressRunnable);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "setValue", e);
        }
    }

    public function waitUntilDisplayed() : Void {
    }

    public override function paint(graphics : Graphics) : Void {
    }

}

