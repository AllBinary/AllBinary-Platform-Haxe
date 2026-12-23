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
package org.allbinary.business.category.hierarchy;

import jre.util.HashMap;
import org.allbinary.business.category.CategoryData;
import org.allbinary.business.category.CategoryInterface;
import org.allbinary.logic.string.StringUtil;

class CategoryHierarchy implements CategoryHierarchyInterface {
    private var rootCategoryInterface : CategoryInterface = null;
    private var parentCategoryInterface : CategoryInterface = null;
    private var level : Int;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(CategoryHierarchy);
        if (args.length == 2) {
            final rootCategoryInterface : CategoryInterface = args[0];
            final parentCategoryInterface : CategoryInterface = args[1];
            this._newCategoryHierarchy0(rootCategoryInterface, parentCategoryInterface);
        }
        else if (args.length == 3 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "CategoryInterface" : (args[0] == null || Std.isOfType(args[0], CategoryInterface))) && (jdeclared != null && jdeclared[1] != null ? jdeclared[1] == "CategoryInterface" : (args[1] == null || Std.isOfType(args[1], CategoryInterface))) && Std.isOfType(args[2], Int)) {
            final rootCategoryInterface : CategoryInterface = args[0];
            final parentCategoryInterface : CategoryInterface = args[1];
            final level : Int = args[2];
            this._newCategoryHierarchy1(rootCategoryInterface, parentCategoryInterface, level);
        }
        else if (args.length == 3) {
            final rootCategoryInterface : CategoryInterface = args[0];
            final parentCategoryInterface : CategoryInterface = args[1];
            final categoryPropertiesHashMap : HashMap<Dynamic, Dynamic> = args[2];
            this._newCategoryHierarchy2(rootCategoryInterface, parentCategoryInterface, categoryPropertiesHashMap);
        }
    }

    private function _newCategoryHierarchy0(rootCategoryInterface : CategoryInterface, parentCategoryInterface : CategoryInterface) : Void {
        this.level = 0;
        this.setRoot(rootCategoryInterface);
        this.setParent(parentCategoryInterface);
    }

    private function _newCategoryHierarchy1(rootCategoryInterface : CategoryInterface, parentCategoryInterface : CategoryInterface, level : Int) : Void {
        this.level = level;
        this.setRoot(rootCategoryInterface);
        this.setParent(parentCategoryInterface);
    }

    private function _newCategoryHierarchy2(rootCategoryInterface : CategoryInterface, parentCategoryInterface : CategoryInterface, categoryPropertiesHashMap : HashMap<Dynamic, Dynamic>) : Void {
        var levelString : String = StringUtil.getInstance().getNonNull((cast categoryPropertiesHashMap.get(CategoryData.getInstance().LEVEL) : String));
        this.level = jre.lang.JavaObject.intValue(jre.lang.Integer.valueOf(levelString));
        this.setRoot(rootCategoryInterface);
        this.setParent(parentCategoryInterface);
    }

    public function getLevel() : Int {
        return this.level;
    }

    public function getLevelString() : String {
        return Std.string(this.level);
    }

    public function setLevel(level : Int) : Void {
        this.level = level;
    }

    public function setParent(categoryInterface : CategoryInterface) : Void {
        this.parentCategoryInterface = categoryInterface;
    }

    public function setRoot(categoryInterface : CategoryInterface) : Void {
        this.rootCategoryInterface = categoryInterface;
    }

    public function getRoot() : CategoryInterface {
        return this.rootCategoryInterface;
    }

    public function getParent() : CategoryInterface {
        return this.parentCategoryInterface;
    }

}

