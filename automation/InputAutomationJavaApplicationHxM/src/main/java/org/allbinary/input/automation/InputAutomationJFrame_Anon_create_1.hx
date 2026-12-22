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
package org.allbinary.input.automation;

import org.allbinary.thread.ARunnable;
import jre.net.URI;
import jre.net.URL;
import jre.awt.Desktop;
import jre.util.List;
//import javax.swing.ImageIcon;
//import javax.swing.JDialog;
//import javax.help.HelpSet;
//import javax.help.event.HelpSetEvent;
//import javax.help.event.HelpSetListener;
import bundle.input.automation.InputAutomationBundleActivatorListenerInterface;
import bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener;
import bundle.input.automation.robot.InputAutomationRobotChangeListener;
import org.allbinary.globals.AppUrlGlobals;
import org.allbinary.globals.URLGLOBALS;
import org.allbinary.gui.dialog.BasicTextJDialog;
import org.allbinary.gui.swing.workers.JListSwingWorker;
import org.allbinary.input.automation.configuration.InputAutomationConfiguration;
import org.allbinary.input.automation.configuration.InputAutomationConfigurationFactory;
import org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent;
import org.allbinary.input.automation.module.InputAutomationModuleFactoryFactory;
import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface;
import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration;
import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations;
import org.allbinary.input.automation.osgi.DesktopBundle;
import org.allbinary.input.automation.robot.InputRobotFactory;
import org.allbinary.input.automation.robot.osgi.InputAutomationRobotChangeEvent;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.java.help.JavaHelpUtil;
import org.allbinary.logic.system.loader.WebappClassLoaderInfo;
import org.allbinary.logic.system.security.licensing.InputAutomationClientInformationFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.thread.RunnableInterface;
import jre.awt.Dimension;
import jre.awt.EventQueue;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import java.awt.event.FocusAdapter;
import jre.awt.event.FocusEvent;
import jre.awt.event.WindowEvent;
//import java.awt.event.WindowFocusListener;
//import javax.swing.GroupLayout;
//import javax.swing.JCheckBoxMenuItem;
//import javax.swing.JFrame;
//import javax.swing.JLabel;
//import javax.swing.JList;
//import javax.swing.JMenu;
//import javax.swing.JMenuBar;
//import javax.swing.JMenuItem;
//import javax.swing.JPanel;
//import javax.swing.JScrollPane;
//import javax.swing.JTabbedPane;
//import javax.swing.WindowConstants;
//import javax.swing.event.ListSelectionEvent;
//import javax.swing.event.ListSelectionListener;

@:allow(org.allbinary.input.automation) class InputAutomationJFrame_Anon_create_1 extends ARunnable {
    public var inputAutomationBundleActivatorListenerInterface : InputAutomationBundleActivatorListenerInterface;
    public function new(inputAutomationBundleActivatorListenerInterface : InputAutomationBundleActivatorListenerInterface) {
        super();
        this.inputAutomationBundleActivatorListenerInterface = inputAutomationBundleActivatorListenerInterface;
    }

    public override function run() : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        try {
            logUtil.putF("Running", this, commonStrings.RUN);
            InputAutomationJFrame.INPUTAUTOMATION_JFRAME = new InputAutomationJFrame();
            InputRobotFactory.getInstance().addListener(InputAutomationJFrame.getInstance());
            if (inputAutomationBundleActivatorListenerInterface != null) {
                inputAutomationBundleActivatorListenerInterface.registerAsService();
                inputAutomationBundleActivatorListenerInterface.useServices();
            }
            InputAutomationJFrame.INPUTAUTOMATION_JFRAME.setVisible(true);
        } catch (e : haxe.Exception) {
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
        }
    }

}

