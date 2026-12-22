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

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.CircularIndexUtil;
import org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.CellPositionsUtil;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.util.BasicArrayListS;
import org.allbinary.util.BasicArrayListUtil;

class GeographicMapCellPositionArea extends GeographicMapCellPositionAreaBase {
    private final cellPositionsUtil : CellPositionsUtil;
    private final layerCoveringCellPositionsUtil : LayerCoveringCellPositionsUtil;
    private final reusableOccupyingGeographicMapCellPositionList : BasicArrayList;
    private final reusableSurroundingGeographicMapCellPositionList : BasicArrayList;
    private final surroundingCircularIndexUtil : CircularIndexUtil;
    private final layerInterface : AllBinaryLayer;
    private var LIST : BasicArrayList;
    private var occupyingGeographicMapCellPositionList : BasicArrayList;
    private var surroundingGeographicMapCellPositionList : BasicArrayList;
    public function new(layerInterface : AllBinaryLayer) {
        super();
        this.cellPositionsUtil = CellPositionsUtil.getInstance();
        this.layerCoveringCellPositionsUtil = LayerCoveringCellPositionsUtil.getInstance();
        this.reusableOccupyingGeographicMapCellPositionList = new BasicArrayListS(4);
        this.reusableSurroundingGeographicMapCellPositionList = new BasicArrayListS(12);
        this.surroundingCircularIndexUtil = CircularIndexUtil.createInstance(0);
        this.LIST = BasicArrayListUtil.getInstance().getImmutableInstance();
        this.occupyingGeographicMapCellPositionList = this.LIST;
        this.surroundingGeographicMapCellPositionList = this.LIST;
        this.layerInterface = layerInterface;
    }

    // throws Exception
    public override function update(geographicMapInterface : BasicGeographicMap) : Void {
        this.occupyingGeographicMapCellPositionList = this.layerCoveringCellPositionsUtil.getAllXY(geographicMapInterface, this.layerInterface, this.layerInterface.getXP(), this.layerInterface.getYP(), this.reusableOccupyingGeographicMapCellPositionList);
        this.surroundingGeographicMapCellPositionList = this.cellPositionsUtil.getAllSurrounding(geographicMapInterface, this.occupyingGeographicMapCellPositionList, this.reusableSurroundingGeographicMapCellPositionList);
        this.surroundingCircularIndexUtil.setSize(this.surroundingGeographicMapCellPositionList.size());
    }

    public override function getOccupyingGeographicMapCellPositionList() : BasicArrayList {
        return this.occupyingGeographicMapCellPositionList;
    }

    public override function getSurroundingGeographicMapCellPositionList() : BasicArrayList {
        return this.surroundingGeographicMapCellPositionList;
    }

    public override function getNextSurroundingGeographicMapCellPosition() : GeographicMapCellPosition {
        final geographicMapCellPosition : GeographicMapCellPosition = (cast this.surroundingGeographicMapCellPositionList.get(this.surroundingCircularIndexUtil.getIndex()) : GeographicMapCellPosition);
        this.surroundingCircularIndexUtil.next();
        return geographicMapCellPosition;
    }

}

