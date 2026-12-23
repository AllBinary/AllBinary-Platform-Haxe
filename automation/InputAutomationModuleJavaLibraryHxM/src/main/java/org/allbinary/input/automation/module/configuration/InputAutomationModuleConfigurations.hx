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
package org.allbinary.input.automation.module.configuration;

import jre.io.File;
import jre.io.FileInputStream;
import jre.util.HashMap;
import jre.util.List;
import org.allbinary.data.tree.dom.document.DomDocumentHelper;
import org.allbinary.input.automation.module.InputAutomationModuleData;
import org.allbinary.input.automation.module.NewInputAutomationModulesData;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

class InputAutomationModuleConfigurations {
    public var logUtil : LogUtil = LogUtil.getInstance();
    private var hashMap : HashMap<Dynamic, Dynamic> = null;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(InputAutomationModuleConfigurations);
        if (args.length == 2 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "AbeClientInformationInterface" : (args[0] == null || Std.isOfType(args[0], AbeClientInformationInterface))) && (jdeclared != null && jdeclared[1] != null ? jdeclared[1] == "File" : (args[1] == null || Std.isOfType(args[1], File)))) {
            final abeClientInformation : AbeClientInformationInterface = args[0];
            final file : File = args[1];
            this._newInputAutomationModuleConfigurations0(abeClientInformation, file);
        }
        else if (args.length == 2) {
            final abeClientInformation : AbeClientInformationInterface = args[0];
            final document : Document = args[1];
            this._newInputAutomationModuleConfigurations1(abeClientInformation, document);
        }
        else if (args.length == 1) {
            final inputAutomationModuleConfigurationList : List<InputAutomationModuleConfiguration> = args[0];
            this._newInputAutomationModuleConfigurations2(inputAutomationModuleConfigurationList);
        }
        else if (args.length == 0) {
            this._newInputAutomationModuleConfigurations3();
        }
    }

    private function _newInputAutomationModuleConfigurations0(abeClientInformation : AbeClientInformationInterface, file : File) : Void {
        this.setHashMap(new HashMap());
        final bytes : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...100000) 0]);
        final idFile : FileInputStream = new FileInputStream(file);
        final length : Int = idFile.read(bytes);
        final data : String = jre.lang.JavaString.fromBytes(bytes);
        final endIndex : Int = data.lastIndexOf(String.fromCharCode(">".code));
        final document : Document = DomDocumentHelper.create(data.substring(0, endIndex + 1));
        final nodeList : NodeList = document.getElementsByTagName(NewInputAutomationModulesData.NAME);
        if (nodeList.getLength() > 0) {
            final nameNodeList : NodeList = document.getElementsByTagName(InputAutomationModuleData.NAME);
            this.logUtil.putF("Number Of Module(s) Specified: " + nameNodeList.getLength(), this, "Contructor");
            for (index in 0...nameNodeList.getLength()) {
                final node : Node = nameNodeList.item(index);
                this.add(new InputAutomationModuleConfiguration(abeClientInformation, node));
            }
        }
    }

    private function _newInputAutomationModuleConfigurations1(abeClientInformation : AbeClientInformationInterface, document : Document) : Void {
        this.setHashMap(new HashMap());
        final nameNodeList : NodeList = document.getElementsByTagName(InputAutomationModuleData.NAME);
        this.logUtil.putF("Number Of Module(s) Specified: " + nameNodeList.getLength(), this, "Contructor");
        for (index in 0...nameNodeList.getLength()) {
            var node : Node = nameNodeList.item(index);
            this.add(new InputAutomationModuleConfiguration(abeClientInformation, node));
        }
    }

    private function _newInputAutomationModuleConfigurations2(inputAutomationModuleConfigurationList : List<InputAutomationModuleConfiguration>) : Void {
        this.setHashMap(new HashMap());
        final size : Int = inputAutomationModuleConfigurationList.size();
        var inputAutomationModuleConfiguration : InputAutomationModuleConfiguration = null;
        for (index in 0...size) {
            inputAutomationModuleConfiguration = inputAutomationModuleConfigurationList.get(index);
            this.add(inputAutomationModuleConfiguration);
        }
    }

    private function _newInputAutomationModuleConfigurations3() : Void {
        this.setHashMap(new HashMap());
    }

    public function add(inputAutomationModuleConfiguration : InputAutomationModuleConfiguration) : Void {
        this.getHashMap().put(inputAutomationModuleConfiguration.getClassName(), inputAutomationModuleConfiguration);
    }

    public function remove(inputAutomationModuleConfiguration : InputAutomationModuleConfiguration) : Void {
        this.getHashMap().remove(inputAutomationModuleConfiguration.getClassName());
    }

    public function getHashMap() : HashMap<Dynamic, Dynamic> {
        return this.hashMap;
    }

    public function setHashMap(hashMap : HashMap<Dynamic, Dynamic>) : Void {
        this.hashMap = hashMap;
    }

}

