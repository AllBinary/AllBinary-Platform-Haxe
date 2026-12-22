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

import javax.microedition.lcdui.Graphics;
import org.allbinary.animation.RotationAnimation;
import org.allbinary.game.identification.Group;
import org.allbinary.logic.math.BasicDecimal;
import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking;
import org.allbinary.util.BasicArrayList;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullVehicleLayer implements VehicleLayerInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_VEHICLE_LAYER = new NullVehicleLayer();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_VEHICLE_LAYER : NullVehicleLayer;
    private static function get_NULL_VEHICLE_LAYER() : NullVehicleLayer { ensureJavaStaticFields(); return jvalue_NULL_VEHICLE_LAYER; }
    public static var NULL_VEHICLE_LAYER(get, never) : NullVehicleLayer
    #else
    public static final NULL_VEHICLE_LAYER : NullVehicleLayer = new NullVehicleLayer()
    #end
    ;
    public function getName() : String {
        throw new jre.lang.JavaException();
    }

    public function getGroupInterface() : haxe.ds.Vector<Group> {
        throw new jre.lang.JavaException();
    }

    public function setPosition(x : Int, y : Int, z : Int) : Void {
        throw new jre.lang.JavaException();
    }

    public function getHeight() : Int {
        throw new jre.lang.JavaException();
    }

    public function getWidth() : Int {
        throw new jre.lang.JavaException();
    }

    public function getHalfHeight() : Int {
        throw new jre.lang.JavaException();
    }

    public function getHalfWidth() : Int {
        throw new jre.lang.JavaException();
    }

    public function getXP() : Int {
        throw new jre.lang.JavaException();
    }

    public function getYP() : Int {
        throw new jre.lang.JavaException();
    }

    public function getZP() : Int {
        throw new jre.lang.JavaException();
    }

    public function getX2() : Int {
        throw new jre.lang.JavaException();
    }

    public function getY2() : Int {
        throw new jre.lang.JavaException();
    }

    public function getZ2() : Int {
        throw new jre.lang.JavaException();
    }

    public function isVisible() : Bool {
        throw new jre.lang.JavaException();
    }

    public function moveDXYZ(dx : Int, dy : Int, dz : Int) : Void {
        throw new jre.lang.JavaException();
    }

    public function setVisible(visible : Bool) : Void {
        throw new jre.lang.JavaException();
    }

    public function implmentsTickableInterface() : Bool {
        throw new jre.lang.JavaException();
    }

    public function implmentsCollidableInterface() : Bool {
        throw new jre.lang.JavaException();
    }

    public function implmentsGameInputInterface() : Bool {
        throw new jre.lang.JavaException();
    }

    public function implmentsArtificialIntelligenceCompositeInterface() : Bool {
        throw new jre.lang.JavaException();
    }

    public function getType() : Int {
        throw new jre.lang.JavaException();
    }

    public function getVehicleProperties() : VehicleProperties {
        throw new jre.lang.JavaException();
    }

    public function getGameKeyEventList() : BasicArrayList {
        throw new jre.lang.JavaException();
    }

    public function getSpeedBasicDecimal() : BasicDecimal {
        throw new jre.lang.JavaException();
    }

    public function isReadyForExplosion() : Bool {
        throw new jre.lang.JavaException();
    }

    public function getRotationAnimationInterface() : RotationAnimation {
        throw new jre.lang.JavaException();
    }

    public function setRotationAnimationInterface(animationInterface : RotationAnimation) : Void {
        throw new jre.lang.JavaException();
    }

    public function isDestroyed() : Bool {
        throw new jre.lang.JavaException();
    }

    public function isFinish() : Bool {
        throw new jre.lang.JavaException();
    }

    public function getFinalPosition() : Int {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function handleFinish() : Void {
        throw new jre.lang.JavaException();
    }

    public function getGeographicMapCellPositionTracking() : GeographicMapCellPositionTracking {
        throw new jre.lang.JavaException();
    }

    public function getGeographicMapCellHistoryArray() : haxe.ds.Vector<GeographicMapCellHistory> {
        throw new jre.lang.JavaException();
    }

    public function setGeographicMapCellHistoryArray(geographicMapCellHistory : haxe.ds.Vector<GeographicMapCellHistory>) : Void {
        throw new jre.lang.JavaException();
    }

    public function paint(graphics : Graphics) : Void {
    }

    public function paintThreed(graphics : Graphics) : Void {
    }

    public function new() {
    }
}

