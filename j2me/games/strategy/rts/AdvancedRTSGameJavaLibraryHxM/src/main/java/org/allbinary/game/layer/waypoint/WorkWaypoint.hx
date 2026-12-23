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
package org.allbinary.game.layer.waypoint;

import org.allbinary.game.layer.PathFindingLayerInterface;
import org.allbinary.game.layer.RTSLayer;
import org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPosition;
import org.allbinary.game.layer.geological.resources.GeologicalResource;
import org.allbinary.game.layer.unit.UnitLayer;
import org.allbinary.game.layer.unit.UnitWaypointBehavior;
import org.allbinary.media.audio.WorkSound;
import org.allbinary.util.BasicArrayList;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class WorkWaypoint extends Waypoint {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_ID = SmallIntegerSingletonFactory.getInstance().getAt(25);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_ID : Null<Int>;
    private static function get_ID() : Null<Int> { ensureJavaStaticFields(); return jvalue_ID; }
    public static var ID(get, never) : Null<Int>
    #else
    public static final ID : Null<Int> = SmallIntegerSingletonFactory.getInstance().getAt(25)
    #end
    ;
    public function new(ownerLayer : PathFindingLayerInterface) {
        super(ownerLayer, WorkSound.getInstance());
    }

    public override function visit(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], UnitLayer))) {
            this.visit_UnitLayer(args[0]);
            return null;
        }
        return super.visit(...args);
    }

    // throws Exception
    public function visit_UnitLayer(unitLayer : UnitLayer) : Void {
        if (unitLayer.getGroupInterface()[0] != this.ownerLayer.getGroupInterface()[0]) {
            return;
        }
        final size : Int = this.getConnectedWaypointList().size();
        if (size > 0) {
            final occupyList : BasicArrayList = this.ownerLayer.getGeographicMapCellPositionArea().getOccupyingGeographicMapCellPositionList();
            var outOfResources : Bool = true;
            var geologicalGeographicMapCellPosition : GeologicalGeographicMapCellPosition = null;
            var geologicalResource : GeologicalResource = null;
            {
                var index : Int = occupyList.size();
                while (--index >= 0) {
                geologicalGeographicMapCellPosition = (cast occupyList.get(index) : GeologicalGeographicMapCellPosition);
                geologicalResource = geologicalGeographicMapCellPosition.getGeologicalResource();
                if (geologicalResource.getTotal() >= 1) {
                    outOfResources = false;
                    final maxResourceLoad : Int = jre.lang.JavaNumber.toInt(unitLayer.getMaxResourceLoad());
                    geologicalResource.remove(maxResourceLoad);
                    unitLayer.setLoad(maxResourceLoad);
                }
                }
            }
            final waypointInfoHudPaintable : WaypointInfoHudPaintable = (cast this.ownerLayer.getHudPaintable() : WaypointInfoHudPaintable);
            if (this.ownerLayer == (cast (waypointInfoHudPaintable.getRtsLayer()))) {
                waypointInfoHudPaintable.updateSelectionInfo();
            }
            if (!outOfResources) {
                final unitWaypointBehavior : UnitWaypointBehavior = (cast unitLayer.getWaypointBehavior() : UnitWaypointBehavior);
                var rtsLayer : RTSLayer = null;
                while (this.getConnectedWaypointList().size() > 0) {
                    rtsLayer = (cast this.getConnectedWaypointList().get(0) : RTSLayer);
                    if (rtsLayer.isDestroyed()) {
                        this.getConnectedWaypointList().remove(rtsLayer);
                    } else {
                        unitWaypointBehavior.insertWaypoint(0, rtsLayer);
                        break;
                    }
                }
            }
        }
    }

    public override function getType() : Int {
        return 2;
    }

}

