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

import javax.microedition.lcdui.Graphics;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.graphics.paint.Paintable;
import org.allbinary.logic.string.StringMaker;

class RTSLayerCompositePaintable extends Paintable {
    private var upgradeCost : String;
    private var downGradeCost : String;
    private final UPGRADE : String = "Up: $";
    private final DOWNGRADE : String = "Down: $-";
    public final upgradableRTSLayerHudPaintable : UpgradableRTSLayerHudPaintable;
    public function new(upgradableRTSLayerHudPaintable : UpgradableRTSLayerHudPaintable) {
        super();
        this.upgradeCost = StringUtil.getInstance().EMPTY_STRING;
        this.downGradeCost = StringUtil.getInstance().EMPTY_STRING;
        this.upgradableRTSLayerHudPaintable = upgradableRTSLayerHudPaintable;
    }

    public function update(rtsLayer : RTSLayer) : Void {
        if (rtsLayer.isUpgradeable()) {
            this.setUpgradeCost(Std.string(new StringMaker().append(this.UPGRADE).appendint(jre.lang.JavaNumber.toInt(rtsLayer.getUpgradeCost()))));
        } else {
            this.setUpgradeCost(StringUtil.getInstance().EMPTY_STRING);
        }
        if (rtsLayer.isDowngradeable()) {
            this.setDownGradeCost(Std.string(new StringMaker().append(this.DOWNGRADE).appendint(jre.lang.JavaNumber.toInt(rtsLayer.getDowngradeCost()))));
        } else {
            this.setDownGradeCost(StringUtil.getInstance().EMPTY_STRING);
        }
    }

    public override function paint(graphics : Graphics) : Void {
        graphics.drawString(this.getDownGradeCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY1, 0);
        graphics.drawString(this.getUpgradeCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY, 0);
    }

    public function setUpgradeCost(upgradeCost : String) : Void {
        this.upgradeCost = upgradeCost;
    }

    public function getUpgradeCost() : String {
        return this.upgradeCost;
    }

    public function setDownGradeCost(downGradeCost : String) : Void {
        this.downGradeCost = downGradeCost;
    }

    public function getDownGradeCost() : String {
        return this.downGradeCost;
    }

}

