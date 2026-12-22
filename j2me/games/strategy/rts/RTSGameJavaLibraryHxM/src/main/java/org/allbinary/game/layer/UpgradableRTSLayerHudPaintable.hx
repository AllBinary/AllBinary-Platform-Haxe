/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
package org.allbinary.game.layer;

import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer;
import org.allbinary.logic.java.character.CharArrayFactory;
import org.allbinary.graphics.displayable.DisplayInfoSingleton;
import org.allbinary.graphics.font.MyFontProcessor;
import org.allbinary.input.motion.button.CommonButtons;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class UpgradableRTSLayerHudPaintable extends SelectionHudPaintable {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new UpgradableRTSLayerHudPaintable();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : UpgradableRTSLayerHudPaintable;
    private static function get_instance() : UpgradableRTSLayerHudPaintable { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : UpgradableRTSLayerHudPaintable
    #else
    private static final instance : UpgradableRTSLayerHudPaintable = new UpgradableRTSLayerHudPaintable()
    #end
    ;
    public static function getInstance() : UpgradableRTSLayerHudPaintable {
        return UpgradableRTSLayerHudPaintable.instance;
    }

    private final PERCENT : String = "%";
    private var rtsLayer : CollidableDestroyableDamageableLayer;
    public var costY : Int = 0;
    public var costY1 : Int = 0;
    private var percentCompleteX2 : Int = 0;
    private var rtsLayerCompositePaintableLateInit : RTSLayerCompositePaintable = null;
    private var charHeight : Int = 0;
    private var charWidth : Int = 0;
    public function new() {
        super();
        this.rtsLayer = CollidableDestroyableDamageableLayer.getNullInstance();
        this.percentCompleteArray = CharArrayFactory.getInstance().getZeroCharArray();
    }

    public override function updateMeasurement(graphics : Graphics) : Void {
        super.updateMeasurement(graphics);
        final font : Font = graphics.getFont();
        this.charHeight = font.getHeight();
        this.charWidth = MyFontProcessor.defaultCharWidth(font);
    }

    public override function update_() : Void {
        super.update_();
        final commonButtons : CommonButtons = CommonButtons.getInstance();
        this.costY = (this.y + commonButtons.STANDARD_BUTTON_SIZE);
        this.costY1 = (this.y + commonButtons.STANDARD_BUTTON_SIZE - this.charHeight);
        this.percentCompleteX2 = this.imageX + commonButtons.STANDARD_BUTTON_SIZE - this.charWidth;
        final displayInfoSingleton : DisplayInfoSingleton = DisplayInfoSingleton.getInstance();
        if (displayInfoSingleton.getLastWidth() > 320) {
            this.rtsLayerCompositePaintableLateInit = new UpgradableWideRTSLayerPaintable(this);
        } else {
            this.rtsLayerCompositePaintableLateInit = new RTSLayerCompositePaintable(this);
        }
    }

    public override function updateSelectionInfo() : Void {
        final rtsLayer : RTSLayer = (cast this.getRtsLayer() : RTSLayer);
        this.rtsLayerCompositePaintableLateInit.update(rtsLayer);
        this.setAnimationInterface(rtsLayer.getVerticleBuildAnimationInterface());
        this.setName(rtsLayer.getName());
    }

    private var percentComplete : Int = 0;
    private var percentCompleteX : Int = 0;
    private var percentCompleteArray : haxe.ds.Vector<Int>;
    private var currentTotalDigits : Int = 0;
    public override function updateInfo() : Void {
        final rtsLayer : RTSLayer = (cast this.getRtsLayer() : RTSLayer);
        this.percentComplete = rtsLayer.getPercentComplete();
        if (this.percentComplete < 10) {
            this.percentCompleteX = 32;
        } else if (this.percentComplete < 100) {
            this.percentCompleteX = 24;
        } else {
            this.percentCompleteX = 16;
        }
        this.percentCompleteArray = this.getPrimitiveLongUtil().getCharArray(this.percentComplete);
        this.currentTotalDigits = this.getPrimitiveLongUtil().getCurrentTotalDigits();
    }

    public override function paint(graphics : Graphics) : Void {
        super.paint(graphics);
        this.rtsLayerCompositePaintableLateInit.paint(graphics);
        graphics.drawChars(this.percentCompleteArray, 0, this.currentTotalDigits, this.imageX + this.percentCompleteX, this.costY, 0);
        graphics.drawString(this.PERCENT, this.percentCompleteX2, this.costY, 0);
        this.getAnimationInterface().paintXY(graphics, this.imageX, this.y);
    }

    public function setRtsLayer(rtsLayer : RTSLayer) : Void {
        this.rtsLayer = rtsLayer;
    }

    public function getRtsLayer() : CollidableDestroyableDamageableLayer {
        return this.rtsLayer;
    }

}

