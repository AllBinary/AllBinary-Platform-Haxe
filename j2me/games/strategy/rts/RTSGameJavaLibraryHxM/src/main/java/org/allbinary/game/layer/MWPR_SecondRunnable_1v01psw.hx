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

import org.allbinary.logic.NullUtil;
import org.allbinary.thread.ARunnable;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.media.graphics.geography.pathfinding.MultipassState;
import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListUtil;

//    private boolean first = true;
@:allow(org.allbinary.game.layer) class MWPR_SecondRunnable_1v01psw extends ARunnable {
    public var jouter : MultipassWaypointPathRunnable;
    private final multipassWaypointPathRunnable : MultipassWaypointPathRunnable;
    public function new(jouter : MultipassWaypointPathRunnable, multipassWaypointPathRunnable : MultipassWaypointPathRunnable) {
        super();
        this.jouter = jouter;
        this.multipassWaypointPathRunnable = multipassWaypointPathRunnable;
    }

    public override function run() : Void {
        this.multipassWaypointPathRunnable.processSecondRunnable();
    }

}

