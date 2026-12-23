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

@:allow(org.allbinary.input.automation) class InputAutomationJFrame extends JFrame implements InputAutomationConfigurationModuleChangeListener implements InputAutomationRobotChangeListener implements HelpSetListener {
    public final logUtil : LogUtil;
    public final commonStrings : CommonStrings;
    private var inputAutomationModuleConfigurations : InputAutomationModuleConfigurations;
    private var inputAutomationModuleFactory : InputAutomationModuleFactoryFactory = null;
    private var inputAutomationModuleInterface : InputAutomationModuleFactoryInterface = null;
    private var runnableInterface : RunnableInterface = null;
    private var thread : Thread = null;
    private var helpSet : HelpSet;
    private final uri : URI;
    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.inputAutomationModuleConfigurations = new InputAutomationModuleConfigurations();
        this.uri = new URI("http://geocities.com/allbinary/");
        this.initComponents();
        var url : URL = std.Type.getClass(this).getResource("/help/Help.hs");
        this.logUtil.putF("URL: " + url, this, this.commonStrings.CONSTRUCTOR);
        this.helpSet = JavaHelpUtil.getInstance().getHelpSet(url);
        url = std.Type.getClass(this).getResource("/resources/allbinaryicon8bit.jpg");
        final imageIcon : ImageIcon = new ImageIcon(url);
        this.setIconImage(imageIcon.getImage());
        this.init();
    }

    public function helpSetAdded(helpSetEvent : HelpSetEvent) : Void {
        this.helpSet.add(helpSetEvent.getHelpSet());
    }

    public function helpSetRemoved(helpSetEvent : HelpSetEvent) : Void {
        this.helpSet.remove(helpSetEvent.getHelpSet());
    }

    // throws Exception
    private function init() : Void {
        final inputAutomationConfigurationFactory : InputAutomationConfigurationFactory = InputAutomationConfigurationFactory.getInstance();
        inputAutomationConfigurationFactory.init(InputAutomationClientInformationFactory.getInstance());
        final inputAutomationModuleConfigurationList : List<InputAutomationModuleConfiguration> = inputAutomationConfigurationFactory.inputAutomationConfiguration.getInputAutomationModuleConfigurationList();
        if (inputAutomationModuleConfigurationList == null) {
        } else {
            this.inputAutomationModuleConfigurations = new InputAutomationModuleConfigurations(inputAutomationModuleConfigurationList);
        }
        this.inputAutomationModuleFactory = new InputAutomationModuleFactoryFactory(inputAutomationModuleConfigurations, this);
        (new JListSwingWorker(this.inputAutomationModuleJList, this.inputAutomationModuleFactory.getListModel())).execute();
        this.gameRobotJTabbedPane.setEnabledAt(1, false);
        this.gameRobotJTabbedPane.setSelectedIndex(0);
    }

    private function initComponents() : Void {
        this.noModuleSelectedJDialog = new JDialog();
        this.noModuleSelectedJLabel = new JLabel();
        this.gameRobotJTabbedPane = new JTabbedPane();
        this.inputAutomationModuleJPanel = new JPanel();
        this.jScrollPane1 = new JScrollPane();
        this.inputAutomationModuleJList = new JList();
        this.automationModuleConfigurationJPanel = new JPanel();
        this.mainJMenuBar = new JMenuBar();
        this.processingJMenu = new JMenu();
        this.startJMenuItem = new JMenuItem();
        this.stopJMenuItem = new JMenuItem();
        this.optionsJMenu = new JMenu();
        this.stopOnFocusJCheckBoxMenuItem = new JCheckBoxMenuItem();
        this.toolsJMenu = new JMenu();
        this.helpJMenuItem = new JMenuItem();
        this.updatesJMenuItem = new JMenuItem();
        this.subscriptionJMenuItem = new JMenuItem();
        this.modulesJMenuItem = new JMenuItem();
        this.aboutJMenuItem = new JMenuItem();
        this.noModuleSelectedJDialog.setMinimumSize(new Dimension(200, 100));
        this.noModuleSelectedJLabel.setText("Please Select A Module");
        var noModuleSelectedJDialogLayout : GroupLayout = new GroupLayout(this.noModuleSelectedJDialog.getContentPane());
        this.noModuleSelectedJDialog.getContentPane().setLayout(noModuleSelectedJDialogLayout);
        noModuleSelectedJDialogLayout.setHorizontalGroup(noModuleSelectedJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(noModuleSelectedJDialogLayout.createSequentialGroup().addContainerGap().addComponent(noModuleSelectedJLabel).addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)));
        noModuleSelectedJDialogLayout.setVerticalGroup(noModuleSelectedJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(noModuleSelectedJLabel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 48, Short.MAX_VALUE));
        setDefaultCloseOperation(WindowConstants.EXIT_ON_CLOSE);
        this.setMinimumSize(new Dimension(325, 215));
        setResizable(false);
        addWindowFocusListener(new IAJF_Anon_initComponents_1_1ol827x(this));
        addFocusListener(new IAJF_Anon_initComponents_2_0iona87(this));
        this.gameRobotJTabbedPane.setMinimumSize(new Dimension(320, 200));
        this.inputAutomationModuleJList.setMinimumSize(new Dimension(200, 0));
        this.inputAutomationModuleJList.addListSelectionListener(new IAJF_Anon_initComponents_3_0eij9xt(this));
        this.jScrollPane1.setViewportView(this.inputAutomationModuleJList);
        var inputAutomationModuleJPanelLayout : GroupLayout = new GroupLayout(this.inputAutomationModuleJPanel);
        this.inputAutomationModuleJPanel.setLayout(inputAutomationModuleJPanelLayout);
        inputAutomationModuleJPanelLayout.setHorizontalGroup(inputAutomationModuleJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(inputAutomationModuleJPanelLayout.createSequentialGroup().addComponent(jScrollPane1, GroupLayout.PREFERRED_SIZE, 199, GroupLayout.PREFERRED_SIZE).addContainerGap(367, Short.MAX_VALUE)));
        inputAutomationModuleJPanelLayout.setVerticalGroup(inputAutomationModuleJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(inputAutomationModuleJPanelLayout.createSequentialGroup().addComponent(jScrollPane1, GroupLayout.PREFERRED_SIZE, 330, GroupLayout.PREFERRED_SIZE).addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)));
        this.gameRobotJTabbedPane.addTab("Modules", inputAutomationModuleJPanel);
        var automationModuleConfigurationJPanelLayout : GroupLayout = new GroupLayout(this.automationModuleConfigurationJPanel);
        this.automationModuleConfigurationJPanel.setLayout(automationModuleConfigurationJPanelLayout);
        automationModuleConfigurationJPanelLayout.setHorizontalGroup(automationModuleConfigurationJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 566, Short.MAX_VALUE));
        automationModuleConfigurationJPanelLayout.setVerticalGroup(automationModuleConfigurationJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 334, Short.MAX_VALUE));
        this.gameRobotJTabbedPane.addTab("Configuration", automationModuleConfigurationJPanel);
        this.processingJMenu.setText("Processing");
        this.processingJMenu.setToolTipText("Set module processing state");
        this.startJMenuItem.setText(this.commonStrings.START);
        this.startJMenuItem.addActionListener(new IAJF_Anon_initComponents_4_1b84ucy(this));
        this.processingJMenu.add(this.startJMenuItem);
        this.stopJMenuItem.setText("Stop");
        this.stopJMenuItem.addActionListener(new IAJF_Anon_initComponents_5_1pditd0(this));
        this.processingJMenu.add(this.stopJMenuItem);
        this.mainJMenuBar.add(this.processingJMenu);
        this.optionsJMenu.setText("Options");
        this.optionsJMenu.addActionListener(new IAJF_Anon_initComponents_6_0ixj7vi(this));
        this.stopOnFocusJCheckBoxMenuItem.setSelected(true);
        this.stopOnFocusJCheckBoxMenuItem.setEnabled(false);
        this.stopOnFocusJCheckBoxMenuItem.setLabel("Stop Module On Focus");
        this.stopOnFocusJCheckBoxMenuItem.addActionListener(new IAJF_Anon_initComponents_7_0e7u2h4(this));
        this.optionsJMenu.add(this.stopOnFocusJCheckBoxMenuItem);
        this.mainJMenuBar.add(this.optionsJMenu);
        this.toolsJMenu.setText("Help");
        this.helpJMenuItem.setText("Help");
        this.helpJMenuItem.addActionListener(new IAJF_Anon_initComponents_8_19d9me1(this));
        this.toolsJMenu.add(this.helpJMenuItem);
        this.updatesJMenuItem.setText("Updates");
        this.updatesJMenuItem.addActionListener(new IAJF_Anon_initComponents_9_1myu0wf(this));
        this.toolsJMenu.add(this.updatesJMenuItem);
        this.subscriptionJMenuItem.setText("Subscription");
        this.subscriptionJMenuItem.addActionListener(new IAJF_Anon_initComponents_10_1bu6s0i(this));
        this.toolsJMenu.add(this.subscriptionJMenuItem);
        this.modulesJMenuItem.setText("Module Manager");
        this.modulesJMenuItem.addActionListener(new IAJF_Anon_initComponents_11_1ovuzes(this));
        this.toolsJMenu.add(this.modulesJMenuItem);
        this.aboutJMenuItem.setText("About");
        this.aboutJMenuItem.addActionListener(new IAJF_Anon_initComponents_12_0ifattq(this));
        this.toolsJMenu.add(this.aboutJMenuItem);
        this.mainJMenuBar.add(this.toolsJMenu);
        setJMenuBar(this.mainJMenuBar);
        var layout : GroupLayout = new GroupLayout(getContentPane());
        getContentPane().setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(gameRobotJTabbedPane, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 571, Short.MAX_VALUE));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(gameRobotJTabbedPane, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 359, Short.MAX_VALUE));
        pack();
    }

    private function subscriptionJMenuItemActionPerformed(evt : ActionEvent) : Void {
        try {
            Desktop.getDesktop().browse(this.uri);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "subscriptionJMenuItemActionPerformed", e);
        }
    }

    private function updatesJMenuItemActionPerformed(evt : ActionEvent) : Void {
        try {
            Desktop.getDesktop().browse(this.uri);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "updatesJMenuItemActionPerformed", e);
        }
    }

    private function aboutJMenuItemActionPerformed(evt : ActionEvent) : Void {
        var textJDialog : JDialog = new BasicTextJDialog("Copyright (c) 2002-2007 AllBinary");
        textJDialog.setVisible(true);
        textJDialog.setLocationRelativeTo(this);
    }

    private function modulesJMenuItemActionPerformed(evt : ActionEvent) : Void {
        try {
            new DesktopBundle().start();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "modulesJMenuItemActionPerformed", e);
        }
    }

    private function helpJMenuItemActionPerformed(evt : ActionEvent) : Void {
        JavaHelpUtil.getInstance().show(this.helpSet);
    }

    private function stopOnFocusJCheckBoxMenuItemActionPerformed(evt : ActionEvent) : Void {
    }

    private function optionsJMenuActionPerformed(evt : ActionEvent) : Void {
    }

    private function formWindowLostFocus(evt : WindowEvent) : Void {
        this.logUtil.putF("Nothing", this, "focusLost");
    }

    private function formWindowGainedFocus(evt : WindowEvent) : Void {
        if (this.stopOnFocusJCheckBoxMenuItem.isSelected()) {
            this.logUtil.putF("Stopping", this, "focusGained");
            if (this.runnableInterface != null) {
                this.runnableInterface.setRunning(false);
            }
        }
    }

    private function formFocusLost(evt : FocusEvent) : Void {
    }

    private function formFocusGained(evt : FocusEvent) : Void {
    }

    private function inputAutomationModuleJListValueChanged(evt : ListSelectionEvent) : Void {
        try {
            var gameAutomationRobotModuleNameString : String = (cast this.inputAutomationModuleJList.getSelectedValue() : String);
            if (gameAutomationRobotModuleNameString != null) {
                this.inputAutomationModuleInterface = this.inputAutomationModuleFactory.getInstanceFor(gameAutomationRobotModuleNameString);
                this.getAutomationModuleConfigurationJPanel().removeAll();
                var layout : GroupLayout = (cast this.getAutomationModuleConfigurationJPanel().getLayout() : GroupLayout);
                layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 395, Short.MAX_VALUE).addComponent(this.inputAutomationModuleInterface.getConfigurationJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE));
                layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 256, Short.MAX_VALUE).addComponent(this.inputAutomationModuleInterface.getConfigurationJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE));
                this.gameRobotJTabbedPane.setEnabledAt(1, true);
                this.logUtil.putF("Setting Module: " + gameAutomationRobotModuleNameString + " and Configuration JPanel", this, "gameAutomationRobotModuleJListValueChanged");
            } else {
                this.logUtil.putF("Module name was null", this, "gameAutomationRobotModuleJListValueChanged");
                this.gameRobotJTabbedPane.setEnabledAt(1, false);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "gameAutomationRobotModuleJListValueChanged", e);
        }
    }

    private function stopJMenuItemActionPerformed(evt : ActionEvent) : Void {
        if (this.runnableInterface != null) {
            this.runnableInterface.setRunning(false);
        } else {
            this.noModuleSelectedJDialog.setVisible(true);
            this.noModuleSelectedJDialog.setLocationRelativeTo(this);
        }
    }

    private function startJMenuItemActionPerformed(evt : ActionEvent) : Void {
        try {
            this.logUtil.putF("Starting", this, "startJMenuItemActionPerformed");
            if (this.inputAutomationModuleInterface != null) {
                this.runnableInterface = this.inputAutomationModuleInterface.getInstanceFor();
                if (this.runnableInterface != null) {
                    this.thread = new Thread(this.runnableInterface);
                    this.thread.setPriority(Thread.MIN_PRIORITY + 1);
                    this.thread.start();
                } else {
                    this.logUtil.putF("Runnnable was null", this, "startJMenuItemActionPerformed");
                    this.noModuleSelectedJDialog.setVisible(true);
                    this.noModuleSelectedJDialog.setLocationRelativeTo(this);
                }
            } else {
                this.logUtil.putF("InputAutomationModuleInterface was null", this, "startJMenuItemActionPerformed");
                this.noModuleSelectedJDialog.setVisible(true);
                this.noModuleSelectedJDialog.setLocationRelativeTo(this);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "startJMenuItemActionPerformed", e);
        }
    }

    private static var INPUTAUTOMATION_JFRAME : InputAutomationJFrame = null;
    public static function getInstance() : InputAutomationJFrame {
        return InputAutomationJFrame.INPUTAUTOMATION_JFRAME;
    }

    public static function destroy() : Void {
        InputAutomationJFrame.INPUTAUTOMATION_JFRAME.setVisible(false);
    }

    public static function create(inputAutomationBundleActivatorListenerInterface : InputAutomationBundleActivatorListenerInterface) : Void {
        LogConfigTypeFactory.getInstance();
        final appUrlGlobals : AppUrlGlobals = new AppUrlGlobals();
        appUrlGlobals.setWebappPath("G:/mnt/bc/mydev/work_automation/automation/run/");
        URLGLOBALS.init(appUrlGlobals);
        WebappClassLoaderInfo.setLoader(jre.lang.ClassLoader.getSystemClassLoader());
        EventQueue.invokeLater(new InputAutomationJFrame_Anon_create_1(inputAutomationBundleActivatorListenerInterface));
    }

    // throws Exception
    public static function main(args : haxe.ds.Vector<String>) : Void {
        InputAutomationJFrame.create(null);
    }

    public function getAutomationModuleConfigurationJPanel() : JPanel {
        return this.automationModuleConfigurationJPanel;
    }

    public function setAutomationModuleConfigurationJPanel(automationModuleConfigurationJPanel : JPanel) : Void {
        this.automationModuleConfigurationJPanel = automationModuleConfigurationJPanel;
    }

    public function onAdd(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], InputAutomationRobotChangeEvent))) {
            this.onAdd_InputAutomationRobotChangeEvent(args[0]);
            return null;
        }
        if (args.length == 1) {
            this.onAdd_InputAutomationConfigurationModuleChangeEvent(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: onAdd");
    }

    public function onAdd_InputAutomationRobotChangeEvent(inputAutomationRobotChangeEvent : InputAutomationRobotChangeEvent) : Void {
        try {
            this.logUtil.putF(this.commonStrings.START, this, "onAdd");
            InputRobotFactory.getInstance().add(inputAutomationRobotChangeEvent.getInputAutomationRobotInterfaceWrapper().getInputRobotInterface());
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onAdd", e);
        }
    }

    public function onRemove(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], InputAutomationRobotChangeEvent))) {
            this.onRemove_InputAutomationRobotChangeEvent(args[0]);
            return null;
        }
        if (args.length == 1) {
            this.onRemove_InputAutomationConfigurationModuleChangeEvent(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: onRemove");
    }

    public function onRemove_InputAutomationRobotChangeEvent(inputAutomationRobotChangeEvent : InputAutomationRobotChangeEvent) : Void {
        try {
            this.logUtil.putF(this.commonStrings.START, this, "onRemove");
            InputRobotFactory.getInstance().add(inputAutomationRobotChangeEvent.getInputAutomationRobotInterfaceWrapper().getInputRobotInterface());
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onRemove", e);
        }
    }

    public function onAdd_InputAutomationConfigurationModuleChangeEvent(inputAutomationConfigurationChangeEvent : InputAutomationConfigurationModuleChangeEvent) : Void {
        try {
            this.logUtil.putF(this.commonStrings.START, this, "onAdd");
            this.inputAutomationModuleConfigurations.add(inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration());
            this.init();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onAdd", e);
        }
    }

    public function onRemove_InputAutomationConfigurationModuleChangeEvent(inputAutomationConfigurationChangeEvent : InputAutomationConfigurationModuleChangeEvent) : Void {
        try {
            this.logUtil.putF(this.commonStrings.START, this, "onRemove");
            final inputAutomationConfiguration : InputAutomationConfiguration = InputAutomationConfigurationFactory.getInstance().inputAutomationConfiguration;
            final inputAutomationModuleConfigurationList : List<InputAutomationModuleConfiguration> = inputAutomationConfiguration.getInputAutomationModuleConfigurationList();
            if (inputAutomationModuleConfigurationList == null) {
                final logUtil : LogUtil = LogUtil.getInstance();
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                logUtil.putF("inputAutomationModuleConfigurationList: " + inputAutomationModuleConfigurationList, this, commonStrings.INIT);
                throw new jre.lang.JavaException();
            }
            final inputAutomationModuleConfigurations : InputAutomationModuleConfigurations = new InputAutomationModuleConfigurations(inputAutomationConfiguration.getInputAutomationModuleConfigurationList());
            inputAutomationModuleConfigurations.remove(inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration());
            this.init();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onRemove", e);
        }
    }

    private var aboutJMenuItem : JMenuItem = null;
    private var automationModuleConfigurationJPanel : JPanel = null;
    private var gameRobotJTabbedPane : JTabbedPane = null;
    private var helpJMenuItem : JMenuItem = null;
    private var inputAutomationModuleJList : JList = null;
    private var inputAutomationModuleJPanel : JPanel = null;
    private var jScrollPane1 : JScrollPane = null;
    private var mainJMenuBar : JMenuBar = null;
    private var modulesJMenuItem : JMenuItem = null;
    private var noModuleSelectedJDialog : JDialog = null;
    private var noModuleSelectedJLabel : JLabel = null;
    private var optionsJMenu : JMenu = null;
    private var processingJMenu : JMenu = null;
    private var startJMenuItem : JMenuItem = null;
    private var stopJMenuItem : JMenuItem = null;
    private var stopOnFocusJCheckBoxMenuItem : JCheckBoxMenuItem = null;
    private var subscriptionJMenuItem : JMenuItem = null;
    private var toolsJMenu : JMenu = null;
    private var updatesJMenuItem : JMenuItem = null;
}

