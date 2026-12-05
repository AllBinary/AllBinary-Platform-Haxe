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

@:allow(org.allbinary.game.layer.building) class BIHP_BuildingNumberHud_0343y5r extends NumberStringHud {
    private final baseTextX : Int;
    private final baseY : Int;
    private final row : Int;
    private final prefixLength : Int;
    private final positionBeforeMeasurement : Bool;
    public function new(label : String, maximum : Int, basicHudFactory : BasicHudFactory, basicColor : BasicColor, baseTextX : Int, baseY : Int, row : Int, prefixLength : Int, positionBeforeMeasurement : Bool) {
        super(label, maximum, basicHudFactory.ABSOLUTE, basicHudFactory.HORIZONTAL, 0, basicColor);
        this.baseTextX = baseTextX;
        this.baseY = baseY;
        this.row = row;
        this.prefixLength = prefixLength;
        this.positionBeforeMeasurement = positionBeforeMeasurement;
    }

    public override function updateMeasurement(graphics : Graphics) : Void {
        if (!this.positionBeforeMeasurement) {
            super.updateMeasurement(graphics);
        }
        final font : Font = graphics.getFont();
        this.updateMaxWidth = this.baseTextX + this.prefixLength * font.getHeight();
        this.updateMaxHeight = this.baseY + this.row * font.getHeight();
        if (this.positionBeforeMeasurement) {
            super.updateMeasurement(graphics);
        }
    }

}

