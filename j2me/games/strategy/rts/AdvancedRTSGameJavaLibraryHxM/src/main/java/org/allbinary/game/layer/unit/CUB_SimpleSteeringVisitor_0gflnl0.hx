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
package org.allbinary.game.layer.unit;

import javax.microedition.lcdui.Canvas;
import org.allbinary.game.layer.SteeringVisitor;
import org.allbinary.game.layer.AdvancedRTSGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layer.CollidableRTSBehavior;
import org.allbinary.util.BasicArrayList;
import org.allbinary.game.input.event.GameKeyEventFactory;
import org.allbinary.game.layer.AllBinaryTiledLayer;
import org.allbinary.game.layer.TiledLayerUtil;
import org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.java.bool.BooleanFactory;
import org.allbinary.math.AngleInfo;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface;
import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory;
import org.allbinary.string.CommonStrings;

@:allow(org.allbinary.game.layer.unit) class CUB_SimpleSteeringVisitor_0gflnl0 extends SteeringVisitor {
    public var jouter : CollidableUnitBehavior;
    public override function visit_Any(anyType : Any) : Any {
        final logUtil : LogUtil = LogUtil.getInstance();
        try {
            final ownerLayer : CollidableCompositeLayer = (cast anyType : CollidableCompositeLayer);
            if (this.getList().size() > 0) {
                final allbinaryLayer : CollidableCompositeLayer = (cast this.getList().get(0) : CollidableCompositeLayer);
                var clear : Bool = this.jouter.steer(ownerLayer, allbinaryLayer);
                if (clear) {
                    this.getList().clear();
                    return NullUtil.getInstance().NULL_OBJECT;
                }
                return BooleanFactory.getInstance().TRUE;
            }
            return NullUtil.getInstance().NULL_OBJECT;
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, "visit", e);
            return NullUtil.getInstance().NULL_OBJECT;
        }
    }

    public function new(jouter : CollidableUnitBehavior) {
        super();
        this.jouter = jouter;
    }

}

