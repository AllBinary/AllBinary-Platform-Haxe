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
package org.allbinary.graphics.j2me;

//import java.awt.*;
import jre.io.File;
import jre.util.HashMap;
//import javax.swing.*;
import org.allbinary.data.tree.dom.XslHelper;
import org.allbinary.dom.DomHelper;
import org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog;
import org.allbinary.graphics.j2me.dialog.RotateJDialog;
import org.allbinary.graphics.j2me.workarea.WorkAreaDom;
import org.allbinary.graphics.j2me.workarea.WorkAreaJPanel;
import org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface;
import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent;
import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService;
import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource;
import org.allbinary.gui.dialog.FileJDialog;
import org.allbinary.gui.dialog.FileJDialogListenerInterface;
import org.allbinary.gui.dialog.HashMapJDialogListenerInterface;
import org.allbinary.log.LOGGING;
import org.allbinary.logic.communication.log.GuiLog;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.math.AngleFactory;
import org.allbinary.string.CommonLabels;
import org.allbinary.string.CommonStrings;
import org.w3c.dom.Document;
//import java.awt.BorderLayout;
import jre.awt.Dimension;
//import java.awt.GridLayout;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
import jre.awt.event.KeyEvent;
//import java.awt.event.KeyListener;
//import java.awt.event.MouseAdapter;
//import java.awt.event.MouseEvent;
//import java.awt.event.WindowAdapter;
import jre.awt.event.WindowEvent;
//import javax.swing.JButton;
//import javax.swing.JFrame;
//import javax.swing.JLabel;
//import javax.swing.JMenu;
//import javax.swing.JMenuBar;
//import javax.swing.JMenuItem;
//import javax.swing.JPanel;
//import javax.swing.JTabbedPane;
//import javax.swing.JToolBar;
//import javax.swing.event.ChangeEvent;
//import javax.swing.event.ChangeListener;

@:allow(org.allbinary.graphics.j2me) class MyFrame extends JFrame implements FileJDialogListenerInterface implements HashMapJDialogListenerInterface implements KeyListener {
    public final logUtil : LogUtil;
    private final commonStrings : CommonStrings;
    private final guiLog : GuiLog;
    private final xslHelper : XslHelper;
    private static final MAXWORKAREAS : Int = 10;
    private static var numberOfWorkAreas : Int = 0;
    private final JAVA_TEMPLATE : String = "svgExport.xsl";
    private final SAVEEXTENSION : String = ".gxml";
    private final JAVAEXTENSION : String = ".javax";
    private static final PATH : String = "G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication";
    private static final SAVE_PATH : String = jre.lang.JavaField.text(MyFrame.PATH) + "/save";
    private static final TEMPLATE_EXPORT_PATH : String = jre.lang.JavaField.text(MyFrame.PATH) + "/templates/export";
    private var fileJDialog : FileJDialog;
    private var rotateJDialog : RotateJDialog;
    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.guiLog = GuiLog.getInstance();
        this.xslHelper = XslHelper.getInstance();
        this.initComponents();
        this.setSize(new Dimension(550, 400));
        this.mainJPanel.setSize(new Dimension(550, 400));
        this.jTabbedPane.setSize(new Dimension(550, 400));
        this.fileJDialog = new FileJDialog();
        this.fileJDialog.addFinishedListener(this);
        this.rotateJDialog = new RotateJDialog(this, false);
    }

    private function initComponents() : Void {
        jToolBar1 = new JToolBar();
        this.jButton2 = new JButton();
        this.saveJButton = new JButton();
        this.jButton1 = new JButton();
        this.openJButton = new JButton();
        this.jButton3 = new JButton();
        this.jButton4 = new JButton();
        this.jButton41 = new JButton();
        this.jButton5 = new JButton();
        this.animateJButton = new JButton();
        this.playJButton = new JButton();
        this.stopJjButton = new JButton();
        this.jPanel1 = new JPanel();
        this.mainJPanel = new JPanel();
        this.jTabbedPane = new JTabbedPane();
        this.statusJPanel = new JPanel();
        MyFrame.statusJLabel = new JLabel();
        this.menuJMenuBar = new JMenuBar();
        this.fileJMenu = new JMenu();
        this.newJMenuItem = new JMenuItem();
        this.openJMenuItem = new JMenuItem();
        this.saveJMenuItem = new JMenuItem();
        this.saveAsJMenuItem = new JMenuItem();
        this.exportJMenuItem1 = new JMenuItem();
        this.exitJMenuItem = new JMenuItem();
        this.viewJMenu = new JMenu();
        this.zoomInJMenuItem = new JMenuItem();
        this.zoomOutJMenuItem = new JMenuItem();
        this.objectJMenu = new JMenu();
        this.explodeAllJMenuItem = new JMenuItem();
        this.frameJMenu = new JMenu();
        this.previousFrameJMenuItem = new JMenuItem();
        this.nextFrameJMenuItem = new JMenuItem();
        this.removeJMenuItem = new JMenuItem();
        this.copyJMenuItem1 = new JMenuItem();
        this.insertAfterJMenuItem = new JMenuItem();
        this.insertBeforeJMenuItem = new JMenuItem();
        this.generateJMenu = new JMenu();
        this.centerJMenuItem = new JMenuItem();
        this.autoDamageJMenuItem = new JMenuItem();
        this.autoExplodeJMenuItem = new JMenuItem();
        this.autoGrowJMenuItem = new JMenuItem();
        this.jMenuItem1 = new JMenuItem();
        this.autoRotateGenerationJMenuItem = new JMenuItem();
        this.autoSheildMenuItem = new JMenuItem();
        this.autoShrinkJMenuItem = new JMenuItem();
        this.jMenu1 = new JMenu();
        addWindowListener(new MyFrame_Anon_initComponents_1(this));
        this.jButton2.setText("New");
        this.jButton2.addActionListener(new MyFrame_Anon_initComponents_2(this));
        this.jToolBar1.add(this.jButton2);
        this.saveJButton.setText("Save");
        this.saveJButton.addActionListener(new MyFrame_Anon_initComponents_3(this));
        this.jToolBar1.add(this.saveJButton);
        this.jButton1.setText("Export");
        this.jButton1.addActionListener(new MyFrame_Anon_initComponents_4(this));
        this.jToolBar1.add(this.jButton1);
        this.openJButton.setText("Open");
        this.openJButton.addActionListener(new MyFrame_Anon_initComponents_5(this));
        this.jToolBar1.add(this.openJButton);
        this.jButton3.setText("Copy");
        this.jToolBar1.add(this.jButton3);
        this.jButton4.setText("Insert Before");
        this.jToolBar1.add(this.jButton4);
        this.jButton41.setText("Insert After");
        this.jToolBar1.add(this.jButton41);
        this.jButton5.setText("Delete");
        this.jToolBar1.add(this.jButton5);
        this.animateJButton.setText("AnimateEdit");
        this.jToolBar1.add(this.animateJButton);
        this.playJButton.setText("Play");
        this.playJButton.addMouseListener(new MyFrame_Anon_initComponents_6(this));
        this.jToolBar1.add(this.playJButton);
        this.stopJjButton.setText("Stop");
        this.stopJjButton.addMouseListener(new MyFrame_Anon_initComponents_7(this));
        this.jToolBar1.add(this.stopJjButton);
        getContentPane().add(this.jToolBar1, BorderLayout.NORTH);
        this.jPanel1.setLayout(new GridLayout(1, 0));
        this.mainJPanel.setLayout(new GridLayout(1, 0));
        this.jTabbedPane.setMinimumSize(new Dimension(550, 400));
        this.jTabbedPane.addChangeListener(new MyFrame_Anon_initComponents_8(this));
        this.mainJPanel.add(this.jTabbedPane);
        this.jPanel1.add(this.mainJPanel);
        getContentPane().add(this.jPanel1, BorderLayout.CENTER);
        this.statusJPanel.setLayout(new GridLayout(1, 0));
        MyFrame.statusJLabel.setText("Status Bar");
        this.statusJPanel.add(MyFrame.statusJLabel);
        getContentPane().add(this.statusJPanel, BorderLayout.SOUTH);
        this.fileJMenu.setText("File");
        this.fileJMenu.addActionListener(new MyFrame_Anon_initComponents_9(this));
        this.newJMenuItem.setText("New");
        this.newJMenuItem.addActionListener(new MyFrame_Anon_initComponents_10(this));
        this.fileJMenu.add(this.newJMenuItem);
        this.openJMenuItem.setText("Open");
        this.openJMenuItem.addActionListener(new MyFrame_Anon_initComponents_11(this));
        this.fileJMenu.add(this.openJMenuItem);
        this.saveJMenuItem.setText("Save");
        this.saveJMenuItem.addMouseListener(new MyFrame_Anon_initComponents_12(this));
        this.fileJMenu.add(this.saveJMenuItem);
        this.saveAsJMenuItem.setText("SaveAs");
        this.fileJMenu.add(this.saveAsJMenuItem);
        this.exportJMenuItem1.setText("Export");
        this.exportJMenuItem1.addActionListener(new MyFrame_Anon_initComponents_13(this));
        this.fileJMenu.add(this.exportJMenuItem1);
        this.exitJMenuItem.setText("Exit");
        this.exitJMenuItem.addActionListener(new MyFrame_Anon_initComponents_14(this));
        this.fileJMenu.add(this.exitJMenuItem);
        this.menuJMenuBar.add(this.fileJMenu);
        this.viewJMenu.setText("View");
        this.zoomInJMenuItem.setText("Zoom In");
        this.zoomInJMenuItem.addMouseListener(new MyFrame_Anon_initComponents_15(this));
        this.viewJMenu.add(this.zoomInJMenuItem);
        this.zoomOutJMenuItem.setText("Zoom Out");
        this.zoomOutJMenuItem.addMouseListener(new MyFrame_Anon_initComponents_16(this));
        this.viewJMenu.add(this.zoomOutJMenuItem);
        this.menuJMenuBar.add(this.viewJMenu);
        this.objectJMenu.setText("Objects");
        this.explodeAllJMenuItem.setText("Explode All");
        this.explodeAllJMenuItem.addMouseListener(new MyFrame_Anon_initComponents_17(this));
        this.objectJMenu.add(this.explodeAllJMenuItem);
        this.menuJMenuBar.add(this.objectJMenu);
        this.frameJMenu.setText("Frame");
        this.frameJMenu.addActionListener(new MyFrame_Anon_initComponents_18(this));
        this.previousFrameJMenuItem.setText("Previous");
        this.frameJMenu.add(this.previousFrameJMenuItem);
        this.nextFrameJMenuItem.setText(CommonLabels.getInstance().NEXT);
        this.frameJMenu.add(this.nextFrameJMenuItem);
        this.removeJMenuItem.setText("Remove");
        this.frameJMenu.add(this.removeJMenuItem);
        this.copyJMenuItem1.setText("Copy");
        this.frameJMenu.add(this.copyJMenuItem1);
        this.insertAfterJMenuItem.setText("Ins After");
        this.frameJMenu.add(this.insertAfterJMenuItem);
        this.insertBeforeJMenuItem.setText("Ins Before");
        this.frameJMenu.add(this.insertBeforeJMenuItem);
        this.menuJMenuBar.add(this.frameJMenu);
        this.generateJMenu.setText("Generate");
        this.centerJMenuItem.setText("Center");
        this.centerJMenuItem.addActionListener(new MyFrame_Anon_initComponents_19(this));
        this.generateJMenu.add(this.centerJMenuItem);
        this.autoDamageJMenuItem.setText("Damage");
        this.generateJMenu.add(this.autoDamageJMenuItem);
        this.autoExplodeJMenuItem.setText("Explode");
        this.autoExplodeJMenuItem.addMouseListener(new MyFrame_Anon_initComponents_20(this));
        this.generateJMenu.add(this.autoExplodeJMenuItem);
        this.autoGrowJMenuItem.setText("Grow");
        this.generateJMenu.add(this.autoGrowJMenuItem);
        this.jMenuItem1.setText("Mirror");
        this.jMenuItem1.addActionListener(new MyFrame_Anon_initComponents_21(this));
        this.generateJMenu.add(this.jMenuItem1);
        this.autoRotateGenerationJMenuItem.setText("Rotate");
        this.autoRotateGenerationJMenuItem.addMouseListener(new MyFrame_Anon_initComponents_22(this));
        this.generateJMenu.add(this.autoRotateGenerationJMenuItem);
        this.autoSheildMenuItem.setText("Shield");
        this.generateJMenu.add(this.autoSheildMenuItem);
        this.autoShrinkJMenuItem.setText("Shrink");
        this.generateJMenu.add(this.autoShrinkJMenuItem);
        this.menuJMenuBar.add(this.generateJMenu);
        this.jMenu1.setText("Help");
        this.menuJMenuBar.add(this.jMenu1);
        setJMenuBar(this.menuJMenuBar);
        pack();
    }

    private function explodeAllJMenuItemMousePressed(evt : MouseEvent) : Void {
        try {
            MyCanvasEventService.fire(new MyCanvasEvent((cast new MyCanvasEventSource(MyCanvasEventService.EXPLODE, null) : Any)));
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "explodeAllJMenuItemMousePressed", e);
        }
    }

    private function autoExplodeJMenuItemMousePressed(evt : MouseEvent) : Void {
        try {
            MyCanvasEventService.fire(new MyCanvasEvent((cast new MyCanvasEventSource(MyCanvasEventService.AUTOEXPLODE, null) : Any)));
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "autoExplodeJMenuItemMousePressed", e);
        }
    }

    private function stopJjButtonMousePressed(evt : MouseEvent) : Void {
        this.getSelectedWorkArea().stop();
    }

    private function playJButtonMousePressed(evt : MouseEvent) : Void {
        this.getSelectedWorkArea().play();
    }

    private function autoRotateGenerationJMenuItemMousePressed(evt : MouseEvent) : Void {
        this.rotateJDialog.setVisible(true);
    }

    private function zoomOutJMenuItemMousePressed(evt : MouseEvent) : Void {
        this.getSelectedWorkArea().changeZoom(-1);
    }

    private function zoomInJMenuItemMousePressed(evt : MouseEvent) : Void {
        this.getSelectedWorkArea().changeZoom(1);
    }

    private function openJMenuItemActionPerformed(evt : ActionEvent) : Void {
        this.openGraphics();
    }

    private function exportJMenuItem1ActionPerformed(evt : ActionEvent) : Void {
        this.export();
    }

    private function saveJMenuItemMousePressed(evt : MouseEvent) : Void {
        this.save();
    }

    private function jTabbedPaneStateChanged(evt : ChangeEvent) : Void {
        this.updateSelectedWorkArea();
    }

    private function frameJMenuActionPerformed(evt : ActionEvent) : Void {
    }

    private function exitJMenuItemActionPerformed(evt : ActionEvent) : Void {
        System.exit(0);
    }

    private function newJMenuItemActionPerformed(evt : ActionEvent) : Void {
        this.newGraphics();
    }

    private function fileJMenuActionPerformed(evt : ActionEvent) : Void {
    }

    private function exitForm(evt : WindowEvent) : Void {
        System.exit(0);
    }

    private function openJButtonActionPerformed(evt : ActionEvent) : Void {
        this.openGraphics();
    }

    private function jButton2ActionPerformed(evt : ActionEvent) : Void {
        this.newGraphics();
    }

    private function centerJMenuItemActionPerformed(evt : ActionEvent) : Void {
        try {
            MyCanvasEventService.fire(new MyCanvasEvent((cast new MyCanvasEventSource(MyCanvasEventService.CENTER, null) : Any)));
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "centerJMenuItemActionPerformed", e);
        }
    }

    private function saveJButtonActionPerformed(evt : ActionEvent) : Void {
        this.save();
    }

    private function jButton1ActionPerformed(evt : ActionEvent) : Void {
        this.export();
    }

    private function jMenuItem1ActionPerformed(evt : ActionEvent) : Void {
        try {
            this.getSelectedWorkArea().autoMirror();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "centerJMenuItemActionPerformed", e);
        }
    }

    public function onFiles(files : haxe.ds.Vector<File>) : Void {
        try {
            this.logUtil.putF("Reading: " + files, this, "onFiles");
            for (index in 0...files.length) {
                var document : Document = DomHelper.getInstance().createDocument(files[index]);
                var workAreaJPanel : WorkAreaJPanel = new WorkAreaJPanel(new WorkAreaDom(document), this.getSize());
                workAreaJPanel.setLayout(new GridLayout(1, 1));
                this.add((cast workAreaJPanel : WorkAreaJPanelInterface));
            }
            this.fileJDialog.setVisible(false);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onFiles", e);
        }
    }

    private function newGraphics() : Void {
        try {
            var newName : String = "graphic" + jre.lang.JavaField.text(MyFrame.numberOfWorkAreas);
            var dim : Dimension = this.getSize();
            var newDialog : NewWorkAreaJDialog = new NewWorkAreaJDialog(this, false, dim, newName);
        } catch (e : haxe.Exception) {
            if (LOGGING.contains(LOGGING.MENUEVENT)) {
                this.guiLog.put(this.commonStrings.EXCEPTION, this, "newJMenuItemActionPerformed", e);
            }
        }
    }

    private function openGraphics() : Void {
        try {
            this.logUtil.putF("Starting", this, "openImageJMenuItemActionPerformed");
            this.fileJDialog.setVisible(true);
        } catch (e : haxe.Exception) {
            if (LOGGING.contains(LOGGING.MENUEVENT)) {
                this.guiLog.put(this.commonStrings.EXCEPTION, this, "open", e);
            }
        }
    }

    private function export() : Void {
        try {
            var workAreaJPanel : WorkAreaJPanelInterface = (cast this.jTabbedPane.getSelectedComponent() : WorkAreaJPanelInterface);
            var file : File = new File(MyFrame.SAVE_PATH + "/" + workAreaJPanel.getName() + this.JAVAEXTENSION);
            var document : Document = workAreaJPanel.toDocument();
            this.logUtil.putF("Export: " + DomHelper.getInstance().toString(document), this, "exportJMenuItem1ActionPerformed");
            this.xslHelper.export(file, jre.lang.JavaField.text(MyFrame.TEMPLATE_EXPORT_PATH) + "/" + this.JAVA_TEMPLATE, document);
        } catch (e : haxe.Exception) {
            if (LOGGING.contains(LOGGING.MENUEVENT)) {
                this.guiLog.put(this.commonStrings.EXCEPTION, this, "export", e);
            }
        }
    }

    private function save() : Void {
        try {
            var workAreaJPanel : WorkAreaJPanelInterface = (cast this.jTabbedPane.getSelectedComponent() : WorkAreaJPanelInterface);
            DomHelper.getInstance().save(new File(MyFrame.SAVE_PATH + "/" + workAreaJPanel.getName() + this.SAVEEXTENSION), workAreaJPanel.toDocument());
        } catch (e : haxe.Exception) {
            if (LOGGING.contains(LOGGING.MENUEVENT)) {
                this.guiLog.put(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e);
            }
        }
    }

    // throws Exception
    public function onHashMap(hashMap : HashMap<Dynamic, Dynamic>) : Void {
        var angleIncrementInteger : Null<Int> = (cast hashMap.get((0)) : Null<Int>);
        var totalRotationInteger : Null<Int> = (cast hashMap.get((1)) : Null<Int>);
        this.getSelectedWorkArea().autoRotate(jre.lang.JavaNumber.toInt(angleIncrementInteger), jre.lang.JavaNumber.toInt(totalRotationInteger));
    }

    private function getSelectedWorkArea() : WorkAreaJPanelInterface {
        return (cast this.jTabbedPane.getSelectedComponent() : WorkAreaJPanelInterface);
    }

    public function updateSelectedWorkArea() : Void {
        var numberOfTabs : Int = this.jTabbedPane.getTabCount();
        for (index in 0...numberOfTabs) {
            var workAreaJPanel : WorkAreaJPanelInterface = (cast this.jTabbedPane.getComponentAt(index) : WorkAreaJPanelInterface);
            workAreaJPanel.deselect();
        }
        var workAreaJPanel : WorkAreaJPanelInterface = (cast this.jTabbedPane.getSelectedComponent() : WorkAreaJPanelInterface);
        if (workAreaJPanel != null) {
            workAreaJPanel.select();
        }
    }

    // throws Exception
    public function add(newCanvasInterface : WorkAreaJPanelInterface) : Void {
        try {
            MyFrame.numberOfWorkAreas++;
            if (MyFrame.numberOfWorkAreas == MyFrame.MAXWORKAREAS) {
                throw new jre.lang.JavaException();
            }
            this.jTabbedPane.addTab(newCanvasInterface.getName(), (cast newCanvasInterface : JPanel));
            this.jTabbedPane.setSelectedComponent((cast newCanvasInterface : JPanel));
            var animationThread : Thread = new Thread((cast newCanvasInterface : Runnable));
            animationThread.start();
            this.updateSelectedWorkArea();
        } catch (e : haxe.Exception) {
            if (LOGGING.contains(LOGGING.GRAPHICSCREATION)) {
                this.guiLog.put(this.commonStrings.EXCEPTION, this, "addNewCanvas", e);
            }
        }
    }

    public function keyPressed(keyEvent : KeyEvent) : Void {
        this.getSelectedWorkArea().keyPressed(keyEvent);
    }

    public function keyReleased(keyEvent : KeyEvent) : Void {
    }

    public function keyTyped(keyEvent : KeyEvent) : Void {
    }

    public static function main(args : haxe.ds.Vector<String>) : Void {
        try {
            AngleFactory.getInstance();
            SmallIntegerSingletonFactory.getInstance().init();
            new MyFrame().show();
        } catch (e : haxe.Exception) {
            final logUtil : LogUtil = LogUtil.getInstance();
            logUtil.put(CommonStrings.getInstance().EXCEPTION, null, "main", e);
        }
    }

    private var animateJButton : JButton = null;
    private var autoDamageJMenuItem : JMenuItem = null;
    private var autoExplodeJMenuItem : JMenuItem = null;
    private var autoGrowJMenuItem : JMenuItem = null;
    private var autoRotateGenerationJMenuItem : JMenuItem = null;
    private var autoSheildMenuItem : JMenuItem = null;
    private var autoShrinkJMenuItem : JMenuItem = null;
    private var centerJMenuItem : JMenuItem = null;
    private var copyJMenuItem1 : JMenuItem = null;
    private var exitJMenuItem : JMenuItem = null;
    private var explodeAllJMenuItem : JMenuItem = null;
    private var exportJMenuItem1 : JMenuItem = null;
    private var fileJMenu : JMenu = null;
    private var frameJMenu : JMenu = null;
    private var generateJMenu : JMenu = null;
    private var insertAfterJMenuItem : JMenuItem = null;
    private var insertBeforeJMenuItem : JMenuItem = null;
    private var jButton1 : JButton = null;
    private var jButton2 : JButton = null;
    private var jButton3 : JButton = null;
    private var jButton4 : JButton = null;
    private var jButton41 : JButton = null;
    private var jButton5 : JButton = null;
    private var jMenu1 : JMenu = null;
    private var jMenuItem1 : JMenuItem = null;
    private var jPanel1 : JPanel = null;
    private var jTabbedPane : JTabbedPane = null;
    private var jToolBar1 : JToolBar = null;
    private var mainJPanel : JPanel = null;
    private var menuJMenuBar : JMenuBar = null;
    private var newJMenuItem : JMenuItem = null;
    private var nextFrameJMenuItem : JMenuItem = null;
    private var objectJMenu : JMenu = null;
    private var openJButton : JButton = null;
    private var openJMenuItem : JMenuItem = null;
    private var playJButton : JButton = null;
    private var previousFrameJMenuItem : JMenuItem = null;
    private var removeJMenuItem : JMenuItem = null;
    private var saveAsJMenuItem : JMenuItem = null;
    private var saveJButton : JButton = null;
    private var saveJMenuItem : JMenuItem = null;
    public static var statusJLabel : JLabel = null;
    private var statusJPanel : JPanel = null;
    private var stopJjButton : JButton = null;
    private var viewJMenu : JMenu = null;
    private var zoomInJMenuItem : JMenuItem = null;
    private var zoomOutJMenuItem : JMenuItem = null;
}

