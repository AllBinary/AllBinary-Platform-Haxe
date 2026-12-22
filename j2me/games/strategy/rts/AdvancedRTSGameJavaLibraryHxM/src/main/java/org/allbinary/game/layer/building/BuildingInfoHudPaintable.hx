/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
package org.allbinary.game.layer.building;

import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.ag.layer.hud.basic.NumberStringHud;
import org.allbinary.game.ag.layer.hud.basic.NumberStringHudFactory;
import org.allbinary.game.layer.SelectionHudPaintable;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.game.graphics.hud.BasicHudFactory;
import org.allbinary.game.layer.NullPathFindingLayer;
import org.allbinary.game.layer.PathFindingLayerInterface;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.font.MyFontProcessor;
import org.allbinary.logic.math.MathUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.layer.building) class BuildingInfoHudPaintable extends SelectionHudPaintable {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new BuildingInfoHudPaintable();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil;
    #if cpp
    private static var jvalue_instance : BuildingInfoHudPaintable;
    private static function get_instance() : BuildingInfoHudPaintable { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : BuildingInfoHudPaintable
    #else
    private static final instance : BuildingInfoHudPaintable = new BuildingInfoHudPaintable()
    #end
    ;
    public static function getInstance() : BuildingInfoHudPaintable {
        return BuildingInfoHudPaintable.instance;
    }

    private final HEALTH : String = "Health:";
    private final productivityHud : NumberStringHud;
    private final efficiencyHud : NumberStringHud;
    private final healthHud : NumberStringHud;
    private final maxHealthHud : NumberStringHud;
    private var rtsLayer : PathFindingLayerInterface;
    private var currentHealth : Int;
    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.rtsLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
        this.currentHealth = 0;
        final numberStringHudFactory : NumberStringHudFactory = NumberStringHudFactory.getInstance();
        var productivityHud : NumberStringHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        var efficiencyHud : NumberStringHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        var healthHud : NumberStringHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        var maxHealthHud : NumberStringHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        try {
            final basicHudFactory : BasicHudFactory = BasicHudFactory.getInstance();
            final basicColor : BasicColor = this.getBasicColorP();
            final textX : Int = this.textX;
            final y : Int = this.y;
            productivityHud = new BIHP_BuildingNumberHud_0343y5r("Productivity:", 999, basicHudFactory, basicColor, textX, y, 1, 0, true);
            efficiencyHud = new BIHP_BuildingNumberHud_0343y5r("Efficiency:", 999, basicHudFactory, basicColor, textX, y, 2, 0, false);
            healthHud = new BIHP_BuildingNumberHud_0343y5r(this.HEALTH, 99999, basicHudFactory, basicColor, textX, y, 3, 0, true);
            maxHealthHud = new BIHP_BuildingNumberHud_0343y5r("/ ", 99999, basicHudFactory, basicColor, textX, y, 3, this.HEALTH.length + 1, false);
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
        this.productivityHud = productivityHud;
        this.efficiencyHud = efficiencyHud;
        this.healthHud = healthHud;
        this.maxHealthHud = maxHealthHud;
    }

    public override function updateMeasurement(graphics : Graphics) : Void {
        final font : Font = graphics.getFont();
        final totalLength : Int = this.HEALTH.length + MathUtil.getInstance().getTotalDigits(this.currentHealth);
        this.maxHealthHud.setX(this.textX + MyFontProcessor.defaultStringWidth(font, totalLength));
        this.myFontProcessor = MyFontProcessor.getInstance();
    }

    public override function setBasicColorP(basicColor : BasicColor) : Void {
        super.setBasicColorP(basicColor);
        this.productivityHud.setBasicColorP(basicColor);
        this.efficiencyHud.setBasicColorP(basicColor);
        this.healthHud.setBasicColorP(basicColor);
        this.maxHealthHud.setBasicColorP(basicColor);
    }

    public override function paint(graphics : Graphics) : Void {
        super.paint(graphics);
        this.myFontProcessor.process(graphics);
        this.productivityHud.paint(graphics);
        this.efficiencyHud.paint(graphics);
        this.healthHud.paint(graphics);
        this.maxHealthHud.paint(graphics);
        this.getAnimationInterface().paintXY(graphics, this.imageX, this.y);
    }

    public override function updateSelectionInfo() : Void {
        final buildingLayer : BuildingLayer = (cast this.rtsLayer : BuildingLayer);
        this.setName(buildingLayer.getName());
        this.setAnimationInterface(buildingLayer.getVerticleBuildAnimationInterface());
        this.productivityHud.set(buildingLayer.getProductivity());
        this.efficiencyHud.set(jre.lang.JavaNumber.divide(buildingLayer.getEfficiency(), 100));
        this.currentHealth = buildingLayer.getHealthInterface().getHealth();
        this.healthHud.set(this.currentHealth);
        this.myFontProcessor = this.updateMyFontProcessor;
        this.maxHealthHud.set(buildingLayer.getHealthInterface().getMaxHealth());
    }

    public function setRtsLayer(rtsLayer : PathFindingLayerInterface) : Void {
        this.rtsLayer = rtsLayer;
    }

}

