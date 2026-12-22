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
package org.allbinary.input.automation.module;

import jre.net.URL;
//import javax.help.HelpSet;
//import javax.swing.JPanel;
import org.allbinary.logic.java.help.JavaHelpUtil;

class AbstractInputAutomationFactory extends InputAutomationModuleFactoryInterface {
    private var name : String;
    private var jPanel : JPanel;
    private var helpSet : HelpSet;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(AbstractInputAutomationFactory);
        if (args.length == 3) {
            final name : String = args[0];
            final jPanel : JPanel = args[1];
            final helpSet : HelpSet = args[2];
            super();
            this._newAbstractInputAutomationFactory0(name, jPanel, helpSet);
        }
        else if (args.length == 2) {
            final name : String = args[0];
            final jPanel : JPanel = args[1];
            super();
            this._newAbstractInputAutomationFactory1(name, jPanel);
        }
    }

    private function _newAbstractInputAutomationFactory0(name : String, jPanel : JPanel, helpSet : HelpSet) : Void {
        this.name = name;
        this.jPanel = jPanel;
        this.helpSet = helpSet;
    }

    private function _newAbstractInputAutomationFactory1(name : String, jPanel : JPanel) : Void {
        this.name = name;
        this.jPanel = jPanel;
        var url : URL = std.Type.getClass(this).getResource("/help/Help.hs");
        this.helpSet = JavaHelpUtil.getInstance().getHelpSet(url);
    }

    public override function getName() : String {
        return this.name;
    }

    public override function getConfigurationJPanel() : JPanel {
        return this.jPanel;
    }

    public override function getHelpSet() : HelpSet {
        return this.helpSet;
    }

}

