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
package org.allbinary.logic.communication.log.config;

import org.allbinary.business.entry.EntryData;
import org.allbinary.data.tree.dom.DomNodeHelper;
import org.allbinary.data.tree.dom.DomSearchHelper;
import org.allbinary.logic.java.bool.BooleanUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.w3c.dom.Node;

class LogConfig {
    private var isEnabledField : Bool;
    private var name : String;
    private var description : String;
    private var path : String;
    private var fileName : String;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(LogConfig);
        if (args.length == 4) {
            final aName : String = args[0];
            final aDescription : String = args[1];
            final aPath : String = args[2];
            final aFileName : String = args[3];
            this._newLogConfig0(aName, aDescription, aPath, aFileName);
        }
        else if (args.length == 1) {
            final node : Node = args[0];
            this._newLogConfig1(node);
        }
    }

    private function _newLogConfig0(aName : String, aDescription : String, aPath : String, aFileName : String) : Void {
        this.isEnabledField = false;
        this.name = aName;
        this.description = aDescription;
        this.path = aPath;
        this.fileName = aFileName;
    }

    private function _newLogConfig1(node : Node) : Void {
        var enabledValueNode : Node = DomSearchHelper.getNode(EntryData.getInstance().ENABLE, node.getChildNodes());
        var isEnabledString : String = DomNodeHelper.getTextNodeValue(enabledValueNode);
        this.isEnabledField = BooleanUtil.getInstance().getFromString(isEnabledString);
        var logConfigData : LogConfigData = LogConfigData.getInstance();
        var nameValueNode : Node = DomSearchHelper.getNode(logConfigData.NAME, node.getChildNodes());
        this.name = DomNodeHelper.getTextNodeValue(nameValueNode);
        var descriptionValueNode : Node = DomSearchHelper.getNode(logConfigData.DESCRIPTION, node.getChildNodes());
        this.description = DomNodeHelper.getTextNodeValue(descriptionValueNode);
        var fileValueNode : Node = DomSearchHelper.getNode(logConfigData.FILE, node.getChildNodes());
        this.fileName = DomNodeHelper.getTextNodeValue(fileValueNode);
    }

    public function getName() : String {
        return this.name;
    }

    public function isEnabled() : Bool {
        return this.isEnabledField;
    }

    public function enable() : Void {
        this.isEnabledField = true;
    }

    public function disable() : Void {
        this.isEnabledField = false;
    }

    public function getDescription() : String {
        return this.description;
    }

    public function getFileName() : String {
        return this.fileName;
    }

    public function setName(value : String) : Void {
        this.name = value;
    }

    public function setDescription(value : String) : Void {
        this.description = value;
    }

    public function setPath(value : String) : Void {
        this.path = value;
    }

    public function setFileName(value : String) : Void {
        this.fileName = value;
    }

    // throws Exception
    public function getTypeVector() : BasicArrayList {
        var logKeyVector : BasicArrayList = new BasicArrayListD();
        return logKeyVector;
    }

}

