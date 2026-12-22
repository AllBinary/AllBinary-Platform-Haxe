/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonLabels;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.math.AngleInfo;
import org.allbinary.math.NamedAngle;
import org.allbinary.math.PositionStrings;
import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.util.BasicArrayList;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class RTSLayerSelectedLogHelper extends RTSLayerLogHelper {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instanceC = new RTSLayerSelectedLogHelper();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil;
    #if cpp
    private static var jvalue_instanceC : RTSLayerSelectedLogHelper;
    private static function get_instanceC() : RTSLayerSelectedLogHelper { ensureJavaStaticFields(); return jvalue_instanceC; }
    private static var instanceC(get, never) : RTSLayerSelectedLogHelper
    #else
    private static final instanceC : RTSLayerSelectedLogHelper = new RTSLayerSelectedLogHelper()
    #end
    ;
    public static function getInstance() : RTSLayerSelectedLogHelper {
        return RTSLayerSelectedLogHelper.instanceC;
    }

    private final commonSeps : CommonSeps;
    private final positionStrings : PositionStrings;
    private final TRACKTO_TURNTO : String = "trackTo:turnTo";
    public override function setClosestGeographicMapCellHistory(associatedAdvancedRTSGameLayer : PathFindingLayerInterface, pathsList : BasicArrayList) : Void {
        final stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(CommonLabels.getInstance().START);
        stringBuffer.appendint(pathsList.size());
        stringBuffer.append(" -> ");
        stringBuffer.append(StringUtil.getInstance().toString(pathsList));
        this.logUtil.putF(Std.string(stringBuffer), this, "selected: setClosestGeographicMapCellHistory");
    }

    public override function trackTo(associatedAdvancedRTSGameLayer : PathFindingLayerInterface, nextUnvisitedPathGeographicMapCellPosition : GeographicMapCellPosition, dx : Int, dy : Int, reason : String) : Void {
        final stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(StringUtil.getInstance().toString(nextUnvisitedPathGeographicMapCellPosition));
        stringBuffer.append(this.positionStrings.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.positionStrings.DY_LABEL);
        stringBuffer.appendint(dy);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(reason);
        this.logUtil.putF(Std.string(stringBuffer), this, "selected: trackTo");
    }

    public override function turnTo(associatedAdvancedRTSGameLayer : PathFindingLayerInterface, dx : Int, dy : Int, angleInfo : AngleInfo, angle : Int, movementAngle : NamedAngle, evading : Bool, targetAngle : Int) : Void {
        final stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" steering - ");
        stringBuffer.append(this.positionStrings.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.positionStrings.DY_LABEL);
        stringBuffer.appendint(dy);
        stringBuffer.append(" angle: ");
        stringBuffer.appendint(angle);
        stringBuffer.append(" movementAngle: ");
        stringBuffer.append(movementAngle.name);
        stringBuffer.append(this.commonSeps.FORWARD_SLASH);
        stringBuffer.appendshort(jre.lang.JavaNumber.toInt(movementAngle.getValue()));
        if (angleInfo != null) {
            final angleIncrement : Int = angleInfo.getAngleIncrementInfo().getAngleIncrement();
            stringBuffer.append(" angleIncrement: ");
            stringBuffer.appendshort(angleIncrement);
        }
        stringBuffer.append(" Evading: ");
        stringBuffer.appendboolean(evading);
        this.logUtil.putF(Std.string(stringBuffer), this, this.TRACKTO_TURNTO);
    }

    public override function doneMoving(associatedAdvancedRTSGameLayer : PathFindingLayerInterface) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - done moving 0,0")), this, this.TRACKTO_TURNTO);
    }

    public override function closeEnough(associatedAdvancedRTSGameLayer : PathFindingLayerInterface) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - close enough")), this, this.TRACKTO_TURNTO);
    }

    public override function movingLeft(associatedAdvancedRTSGameLayer : PathFindingLayerInterface) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingLeft")), this, this.TRACKTO_TURNTO);
    }

    public override function movingRight(associatedAdvancedRTSGameLayer : PathFindingLayerInterface) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingRight")), this, this.TRACKTO_TURNTO);
    }

    public override function movingUp(associatedAdvancedRTSGameLayer : PathFindingLayerInterface) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingUp")), this, this.TRACKTO_TURNTO);
    }

    public override function movingDown(associatedAdvancedRTSGameLayer : PathFindingLayerInterface) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingDown")), this, this.TRACKTO_TURNTO);
    }

    public override function currentMoveEnded(associatedAdvancedRTSGameLayer : PathFindingLayerInterface) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - correct angle, but movement not needed for current deltas so reseting movement angle")), this, this.TRACKTO_TURNTO);
    }

    public override function evade(associatedAdvancedRTSGameLayer : PathFindingLayerInterface) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - evade")), this, this.TRACKTO_TURNTO);
    }

    public override function rotateLeft(associatedAdvancedRTSGameLayer : PathFindingLayerInterface) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - rotating left")), this, this.TRACKTO_TURNTO);
    }

    public override function rotateRight(associatedAdvancedRTSGameLayer : PathFindingLayerInterface) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - rotating right")), this, this.TRACKTO_TURNTO);
    }

    public override function handle(associatedAdvancedRTSGameLayer : PathFindingLayerInterface, movementAngle : NamedAngle) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - movementAngle: ").append(movementAngle.name).append(this.commonSeps.FORWARD_SLASH).appendshort(jre.lang.JavaNumber.toInt(movementAngle.getValue()))), this, this.TRACKTO_TURNTO);
    }

    public override function noRotation(associatedAdvancedRTSGameLayer : PathFindingLayerInterface) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - Do not rotate")), this, this.TRACKTO_TURNTO);
    }

    public override function notOnPath(associatedAdvancedRTSGameLayer : PathFindingLayerInterface, geographicMapCellHistory : GeographicMapCellHistory, currentGeographicMapCellPosition : GeographicMapCellPosition, pathList : BasicArrayList) : Void {
        final stringUtil : StringUtil = StringUtil.getInstance();
        this.logUtil.putF(Std.string(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(CommonSeps.getInstance().SPACE).appendint(jre.lang.JavaNumber.toInt(geographicMapCellHistory.getTotalVisited())).append(CommonSeps.getInstance().SPACE).append(stringUtil.toString(currentGeographicMapCellPosition)).append(" - trying to move but not on path: ").append(stringUtil.toString(pathList))), this, "turnTo");
    }

    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonSeps = CommonSeps.getInstance();
        this.positionStrings = PositionStrings.getInstance();
    }
}

