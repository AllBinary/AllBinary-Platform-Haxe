/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

import org.allbinary.animation.caption.CaptionAnimationHelperBase;
import org.allbinary.game.identification.Group;
import org.allbinary.game.layer.waypoint.Waypoint2LogHelper;
import org.allbinary.game.layer.waypoint.WaypointLogHelper;
import org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper;
import org.allbinary.game.tracking.TrackingEvent;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.util.BasicArrayList;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullPathFindingLayer implements PathFindingLayerInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_PATH_FINDING_LAYER = new NullPathFindingLayer();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_PATH_FINDING_LAYER : NullPathFindingLayer;
    private static function get_NULL_PATH_FINDING_LAYER() : NullPathFindingLayer { ensureJavaStaticFields(); return jvalue_NULL_PATH_FINDING_LAYER; }
    public static var NULL_PATH_FINDING_LAYER(get, never) : NullPathFindingLayer
    #else
    public static final NULL_PATH_FINDING_LAYER : NullPathFindingLayer = new NullPathFindingLayer()
    #end
    ;
    public function getName() : String {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function getEndGeographicMapCellPositionList() : BasicArrayList {
        throw new jre.lang.JavaException();
    }

    public function shouldHandleStartSameAsEnd() : Bool {
        throw new jre.lang.JavaException();
    }

    public function getGeographicMapCellPositionArea() : GeographicMapCellPositionAreaBase {
        throw new jre.lang.JavaException();
    }

    public function getHudPaintable() : SelectionHudPaintable {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function handleCost(ownerLayer : PathFindingLayerInterface) : Void {
        throw new jre.lang.JavaException();
    }

    public function getParentLayer() : PathFindingLayerInterface {
        throw new jre.lang.JavaException();
    }

    public function getRTSLayer2LogHelper() : RTSLayer2LogHelper {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function setTarget(targetGameLayer : PathFindingLayerInterface) : Void {
        throw new jre.lang.JavaException();
    }

    public function init(...args : Dynamic) : Dynamic {
        if (args.length == 2) {
            this.init_GeographicMapCellHistory_BasicArrayList(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: init");
    }

    // throws Exception
    public function init_GeographicMapCellHistory_BasicArrayList(geographicMapCellHistory : GeographicMapCellHistory, geographicMapCellPositionBasicArrayList : BasicArrayList) : Void {
        throw new jre.lang.JavaException();
    }

    public function getMoveOutOfBuildAreaPath(geographicMapCellPosition : GeographicMapCellPosition) : BasicArrayList {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function setClosestGeographicMapCellHistory(pathsList : BasicArrayList) : Void {
        throw new jre.lang.JavaException();
    }

    public function teleportTo(geographicMapCellPosition : GeographicMapCellPosition) : Void {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function setLoad(resource : Int) : Void {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function getSurroundingGeographicMapCellPositionList() : BasicArrayList {
        throw new jre.lang.JavaException();
    }

    public function isSelected() : Bool {
        throw new jre.lang.JavaException();
    }

    public function shouldAddWaypointFromBuilding() : Bool {
        throw new jre.lang.JavaException();
    }

    public function isShowMoreCaptionStates() : Bool {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function trackTo(reason : String) : Void {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function trackToDXY(dx : Int, dy : Int) : Void {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function buildingChase(allbinaryLayer : AllBinaryLayer, cellPosition : GeographicMapCellPosition) : Bool {
        throw new jre.lang.JavaException();
    }

    public function getTrackingEvent() : TrackingEvent {
        throw new jre.lang.JavaException();
    }

    public function allStop() : Void {
        throw new jre.lang.JavaException();
    }

    public function isWaypointListEmptyOrOnlyTargets() : Bool {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function getCurrentGeographicMapCellPosition() : GeographicMapCellPosition {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function getTopLeftGeographicMapCellPosition() : GeographicMapCellPosition {
        throw new jre.lang.JavaException();
    }

    public function getCaptionAnimationHelper() : CaptionAnimationHelperBase {
        throw new jre.lang.JavaException();
    }

    public function getWaypointBehavior() : WaypointBehaviorBase {
        throw new jre.lang.JavaException();
    }

    public function getWaypointLogHelper() : WaypointLogHelper {
        throw new jre.lang.JavaException();
    }

    public function getWaypoint2LogHelper() : Waypoint2LogHelper {
        throw new jre.lang.JavaException();
    }

    public function getWaypointRunnableLogHelper() : WaypointRunnableLogHelper {
        throw new jre.lang.JavaException();
    }

    public function getGroupInterface() : haxe.ds.Vector<Group> {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function isDestroyed() : Bool {
        throw new jre.lang.JavaException();
    }

    public function getSourceId() : Int {
        throw new jre.lang.JavaException();
    }

    public function new() {
    }
}

