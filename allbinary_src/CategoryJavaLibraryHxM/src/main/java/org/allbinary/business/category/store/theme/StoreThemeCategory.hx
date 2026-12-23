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
package org.allbinary.business.category.store.theme;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.category.Category;
import org.allbinary.business.category.CategoryInterface;
import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface;
import org.allbinary.data.tree.dom.DomSearchHelper;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.visual.theme.ThemeData;
import org.allbinary.logic.visual.theme.ThemeValidation;
import org.allbinary.logic.visual.theme.ThemesData;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

class StoreThemeCategory extends Category implements StoreThemeCategoryInterface {
    private var transformInfoInterface : TransformInfoInterface;
    private var themeVector : BasicArrayList;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(StoreThemeCategory);
        if (args.length == 3) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            final categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface = args[1];
            final level : Int = args[2];
            super(categoryPropertiesFactoryInterface, level);
            this._newStoreThemeCategory0(transformInfoInterface, categoryPropertiesFactoryInterface, level);
        }
        else if (args.length == 4 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "TransformInfoInterface" : (args[0] == null || Std.isOfType(args[0], TransformInfoInterface))) && (jdeclared != null && jdeclared[1] != null ? jdeclared[1] == "CategoryInterface" : (args[1] == null || Std.isOfType(args[1], CategoryInterface))) && (jdeclared != null && jdeclared[2] != null ? jdeclared[2] == "CategoryInterface" : (args[2] == null || Std.isOfType(args[2], CategoryInterface))) && (jdeclared != null && jdeclared[3] != null ? jdeclared[3] == "CategoryPropertiesFactoryInterface" : (args[3] == null || Std.isOfType(args[3], CategoryPropertiesFactoryInterface)))) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            final rootCategoryInterface : CategoryInterface = args[1];
            final parentCategoryInterface : CategoryInterface = args[2];
            final categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface = args[3];
            super(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface);
            this._newStoreThemeCategory1(transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface);
        }
        else if (args.length == 4) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            final node : Node = args[1];
            final categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface = args[2];
            final level : Int = args[3];
            super(categoryPropertiesFactoryInterface, level);
            this._newStoreThemeCategory2(transformInfoInterface, node, categoryPropertiesFactoryInterface, level);
        }
        else if (args.length == 5) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            final node : Node = args[1];
            final rootCategoryInterface : CategoryInterface = args[2];
            final parentCategoryInterface : CategoryInterface = args[3];
            final categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface = args[4];
            super(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface);
            this._newStoreThemeCategory3(transformInfoInterface, node, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface);
        }
    }

    private function _newStoreThemeCategory0(transformInfoInterface : TransformInfoInterface, categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface, level : Int) : Void {
        this.transformInfoInterface = transformInfoInterface;
        this.themeVector = new BasicArrayListD();
    }

    private function _newStoreThemeCategory1(transformInfoInterface : TransformInfoInterface, rootCategoryInterface : CategoryInterface, parentCategoryInterface : CategoryInterface, categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface) : Void {
        this.transformInfoInterface = transformInfoInterface;
        this.themeVector = new BasicArrayListD();
    }

    private function _newStoreThemeCategory2(transformInfoInterface : TransformInfoInterface, node : Node, categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface, level : Int) : Void {
        this.transformInfoInterface = transformInfoInterface;
        this.themeVector = new BasicArrayListD();
        this.addThemes(node);
    }

    private function _newStoreThemeCategory3(transformInfoInterface : TransformInfoInterface, node : Node, rootCategoryInterface : CategoryInterface, parentCategoryInterface : CategoryInterface, categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface) : Void {
        this.transformInfoInterface = transformInfoInterface;
        this.themeVector = new BasicArrayListD();
        this.addThemes(node);
    }

    public function getTransformInfoInterface() : TransformInfoInterface {
        return this.transformInfoInterface;
    }

    // throws Exception
    public function addThemes(node : Node) : Void {
        var themesNode : Node = DomSearchHelper.getNode(ThemesData.getInstance().NAME, node.getChildNodes());
        var nodeList : NodeList = themesNode.getChildNodes();
        for (index in 0...nodeList.getLength()) {
            var themeNode : Node = nodeList.item(index);
            if (jre.lang.JavaObject.compareTo(themeNode.getNodeName(), ThemeData.getInstance().NAME) == 0) {
                this.themeVector.add(new ThemeValidation(this, themeNode));
            }
        }
    }

    public function addTheme(themeValidation : ThemeValidation) : Void {
        this.themeVector.add(themeValidation);
    }

    public function getThemes() : BasicArrayList {
        return this.themeVector;
    }

    // throws Exception
    public override function isValid_() : Null<Bool> {
        if (!jre.lang.JavaObject.booleanValue(super.isValid_())) {
            return false;
        }
        return true;
    }

    // throws Exception
    public override function toHashMap_() : HashMap<Dynamic, Dynamic> {
        var categoryHashMap : HashMap<Dynamic, Dynamic> = super.toHashMap_();
        categoryHashMap.put(ThemesData.getInstance().NAME, this.themeVector);
        return categoryHashMap;
    }

    // throws Exception
    public override function toVector_() : BasicArrayList {
        var categoryVector : BasicArrayList = super.toVector_();
        return categoryVector;
    }

}

