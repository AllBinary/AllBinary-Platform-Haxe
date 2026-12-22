/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
package org.allbinary.graphics.j2me.workarea.canvas;

import org.allbinary.graphics.GPoint;

class Grid {
    public var grid : GPoint;
    public var isGridOnField : Bool = true;
    public var isGridPossibleField : Bool = false;
    private var zoom : Int = 3;
    public var isChanged : Bool = true;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(Grid);
        if (args.length == 0) {
            this._newGrid0();
        }
        else if (args.length == 1) {
            final grid : Grid = args[0];
            this._newGrid1(grid);
        }
    }

    private function _newGrid0() : Void {
    }

    private function _newGrid1(grid : Grid) : Void {
        this.grid = grid.grid;
        this.showGrid(grid.isGridOnField);
        this.isGridPossibleField = grid.isGridPossibleField;
        this.setZoom(grid.getZoom());
    }

    public function isGridOn() : Bool {
        return this.isGridOnField;
    }

    public function isGridPossible() : Bool {
        return this.isGridPossibleField;
    }

    public function getGrid() : GPoint {
        return this.grid;
    }

    public function getZoom() : Int {
        return this.zoom;
    }

    public function showGrid(value : Bool) : Void {
        this.isGridOnField = value;
    }

    public function setZoom(zoom : Int) : Void {
        this.zoom = zoom;
        if (this.zoom < 1) {
            zoom = 1;
        }
        this.isChanged = true;
    }

}

