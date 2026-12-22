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
package org.allbinary.image.gui;

//import java.awt.image.BufferedImage;
import jre.io.File;
import jre.util.Arrays;
import jre.util.Comparator;
//import javax.imageio.ImageIO;
import org.allbinary.gui.dialog.FileJDialog;
import org.allbinary.gui.dialog.FileJDialogListenerInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.media.image.ImageProcessorInput;
import org.allbinary.media.image.ImageProcessorInputCompositeInterface;
import org.allbinary.media.image.analysis.ColorRange;
import org.allbinary.media.image.analysis.ColorRangeInterface;
import org.allbinary.media.image.analysis.ImageAnalysis;
import org.allbinary.media.image.analysis.ImageAnalysisResults;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.string.CommonStrings;
import jre.awt.Dimension;
//import java.awt.GridLayout;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.JButton;
//import javax.swing.JDialog;
//import javax.swing.JFrame;
//import javax.swing.JLabel;
//import javax.swing.JMenu;
//import javax.swing.JMenuBar;
//import javax.swing.JMenuItem;
//import javax.swing.JPanel;
//import javax.swing.JTextField;
//import javax.swing.WindowConstants;
import org.jdesktop.layout.GroupLayout;
import org.jdesktop.layout.LayoutStyle;

@:allow(org.allbinary.image.gui) class ImageToolJFrame extends JFrame implements FileJDialogListenerInterface {
    public final logUtil : LogUtil;
    private final commonStrings : CommonStrings;
    private static var imageProcessorInputCompositeInterface : ImageProcessorInputCompositeInterface = null;
    private var fileJDialog : FileJDialog;
    private var imageProcessorInput : ImageProcessorInput = null;
    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.initComponents();
        final commonPhoneStrings : CommonPhoneStrings = CommonPhoneStrings.getInstance();
        this.setSize(640, 480);
        this.getMaxRedJTextField().setText("255");
        this.getMaxGreenJTextField().setText("255");
        this.getMaxBlueJTextField().setText("255");
        this.getMinRedJTextField().setText(commonPhoneStrings.ZERO);
        this.getMinGreenJTextField().setText(commonPhoneStrings.ZERO);
        this.getMinBlueJTextField().setText(commonPhoneStrings.ZERO);
        this.fileJDialog = new FileJDialog();
        this.fileJDialog.addFinishedListener(this);
    }

    private function initComponents() : Void {
        analysisActionJDialog = new JDialog();
        this.titleJLabel = new JLabel();
        this.colorRangeJLabel = new JLabel();
        this.redJLabel = new JLabel();
        this.minJLabel = new JLabel();
        this.maxJLabel = new JLabel();
        this.greenJLabel = new JLabel();
        this.blueJLabel = new JLabel();
        this.minRedJTextField = new JTextField();
        this.maxRedJTextField = new JTextField();
        this.maxGreenJTextField = new JTextField();
        this.minBlueJTextField = new JTextField();
        this.maxBlueJTextField = new JTextField();
        this.okJButton = new JButton();
        this.minGreenJTextField = new JTextField();
        this.jPanel1 = new JPanel();
        this.mainJMenuBar = new JMenuBar();
        this.fileJMenu = new JMenu();
        this.openImageJMenuItem = new JMenuItem();
        this.processingJMenu = new JMenu();
        this.analyzeJMenuItem = new JMenuItem();
        this.generateSpriteSplitterMenuItem = new JMenuItem();
        this.generateRotationMenuItem = new JMenuItem();
        this.generateMirrorSpriteMenuItem = new JMenuItem();
        this.generateRotationSpriteJMenuItem = new JMenuItem();
        this.createStripImageJMenuItem = new JMenuItem();
        this.mirrorJMenuItem = new JMenuItem();
        this.scaleImagesJMenuItem = new JMenuItem();
        this.canvasImagesJMenuItem = new JMenuItem();
        this.createIconImagesJMenuItem = new JMenuItem();
        this.analysisActionJDialog.setMinimumSize(new Dimension(350, 250));
        this.titleJLabel.setText("              Color At Action Options            ");
        this.colorRangeJLabel.setText("Color Range");
        this.redJLabel.setText("Red:");
        this.minJLabel.setText("Minimum");
        this.maxJLabel.setText("Maximum");
        this.greenJLabel.setText("Green:");
        this.blueJLabel.setText("Blue:");
        this.okJButton.setText("OK");
        this.okJButton.addActionListener(new ImageToolJFrame_Anon_initComponents_1(this));
        var analysisActionJDialogLayout : GroupLayout = new GroupLayout(this.analysisActionJDialog.getContentPane());
        this.analysisActionJDialog.getContentPane().setLayout(analysisActionJDialogLayout);
        analysisActionJDialogLayout.setHorizontalGroup(analysisActionJDialogLayout.createParallelGroup(GroupLayout.LEADING).add(analysisActionJDialogLayout.createSequentialGroup().addContainerGap().add(analysisActionJDialogLayout.createParallelGroup(GroupLayout.LEADING).add(analysisActionJDialogLayout.createSequentialGroup().add(analysisActionJDialogLayout.createParallelGroup(GroupLayout.LEADING).add(blueJLabel).add(greenJLabel).add(redJLabel).add(colorRangeJLabel)).add(29, 29, 29).add(analysisActionJDialogLayout.createParallelGroup(GroupLayout.LEADING).add(GroupLayout.TRAILING, minJLabel, GroupLayout.DEFAULT_SIZE, 58, Short.MAX_VALUE).add(analysisActionJDialogLayout.createParallelGroup(GroupLayout.TRAILING, false).add(GroupLayout.LEADING, minBlueJTextField).add(GroupLayout.LEADING, minGreenJTextField).add(GroupLayout.LEADING, minRedJTextField, GroupLayout.DEFAULT_SIZE, 42, Short.MAX_VALUE).add(GroupLayout.LEADING, okJButton))).addPreferredGap(LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(GroupLayout.TRAILING).add(GroupLayout.LEADING, analysisActionJDialogLayout.createSequentialGroup().add(analysisActionJDialogLayout.createParallelGroup(GroupLayout.TRAILING, false).add(GroupLayout.LEADING, maxRedJTextField).add(GroupLayout.LEADING, analysisActionJDialogLayout.createSequentialGroup().add(1, 1, 1).add(analysisActionJDialogLayout.createParallelGroup(GroupLayout.LEADING).add(maxBlueJTextField).add(maxGreenJTextField, GroupLayout.PREFERRED_SIZE, 43, GroupLayout.PREFERRED_SIZE)))).addPreferredGap(LayoutStyle.RELATED, 17, Short.MAX_VALUE)).add(GroupLayout.LEADING, maxJLabel, GroupLayout.DEFAULT_SIZE, 61, Short.MAX_VALUE)).addContainerGap()).add(GroupLayout.TRAILING, analysisActionJDialogLayout.createSequentialGroup().add(titleJLabel).add(25, 25, 25)))));
        analysisActionJDialogLayout.setVerticalGroup(analysisActionJDialogLayout.createParallelGroup(GroupLayout.LEADING).add(analysisActionJDialogLayout.createSequentialGroup().add(titleJLabel).addPreferredGap(LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(GroupLayout.BASELINE).add(minJLabel).add(colorRangeJLabel).add(maxJLabel)).addPreferredGap(LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(GroupLayout.TRAILING).add(redJLabel).add(analysisActionJDialogLayout.createParallelGroup(GroupLayout.BASELINE).add(minRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).add(maxRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))).addPreferredGap(LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(GroupLayout.TRAILING).add(greenJLabel).add(analysisActionJDialogLayout.createParallelGroup(GroupLayout.BASELINE).add(minGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).add(maxGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))).addPreferredGap(LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(GroupLayout.TRAILING).add(blueJLabel).add(analysisActionJDialogLayout.createParallelGroup(GroupLayout.BASELINE).add(minBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).add(maxBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))).add(16, 16, 16).add(okJButton).addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)));
        setDefaultCloseOperation(WindowConstants.EXIT_ON_CLOSE);
        getContentPane().setLayout(new GridLayout(1, 0));
        this.jPanel1.setLayout(new GridLayout(1, 0));
        getContentPane().add(this.jPanel1);
        this.fileJMenu.setText("File");
        this.fileJMenu.addActionListener(new ImageToolJFrame_Anon_initComponents_2(this));
        this.openImageJMenuItem.setText("Open");
        this.openImageJMenuItem.addActionListener(new ImageToolJFrame_Anon_initComponents_3(this));
        this.fileJMenu.add(this.openImageJMenuItem);
        this.mainJMenuBar.add(this.fileJMenu);
        this.processingJMenu.setText("Processing");
        this.processingJMenu.addActionListener(new ImageToolJFrame_Anon_initComponents_4(this));
        this.analyzeJMenuItem.setText("Image Analyze");
        this.analyzeJMenuItem.addActionListener(new ImageToolJFrame_Anon_initComponents_5(this));
        this.processingJMenu.add(this.analyzeJMenuItem);
        this.generateMirrorSpriteMenuItem.setText("Mirror Sprite Generator");
        this.generateMirrorSpriteMenuItem.addActionListener(new ImageToolJFrame_Anon_initComponents_6(this));
        this.processingJMenu.add(this.generateMirrorSpriteMenuItem);
        this.generateRotationSpriteJMenuItem.setText("Rotation Sprite Generator");
        this.generateRotationSpriteJMenuItem.addActionListener(new ImageToolJFrame_Anon_initComponents_7(this));
        this.processingJMenu.add(this.generateRotationSpriteJMenuItem);
        this.generateSpriteSplitterMenuItem.setText("Sprite Splitter Generator");
        this.generateSpriteSplitterMenuItem.addActionListener(new ImageToolJFrame_Anon_initComponents_8(this));
        this.processingJMenu.add(this.generateSpriteSplitterMenuItem);
        this.generateRotationMenuItem.setText("Rotate Image Generator");
        this.generateRotationMenuItem.addActionListener(new ImageToolJFrame_Anon_initComponents_9(this));
        this.processingJMenu.add(this.generateRotationMenuItem);
        this.createStripImageJMenuItem.setText("Multi Image Unifier");
        this.createStripImageJMenuItem.addActionListener(new ImageToolJFrame_Anon_initComponents_10(this));
        this.processingJMenu.add(this.createStripImageJMenuItem);
        this.mirrorJMenuItem.setText("Mirror Image(s)");
        this.mirrorJMenuItem.addActionListener(new ImageToolJFrame_Anon_initComponents_11(this));
        this.processingJMenu.add(this.mirrorJMenuItem);
        this.scaleImagesJMenuItem.setText("Scale Image(s)");
        this.scaleImagesJMenuItem.addActionListener(new ImageToolJFrame_Anon_initComponents_12(this));
        this.processingJMenu.add(this.scaleImagesJMenuItem);
        this.canvasImagesJMenuItem.setText("Canvas Image(s)");
        this.canvasImagesJMenuItem.addActionListener(new ImageToolJFrame_Anon_initComponents_13(this));
        this.processingJMenu.add(this.canvasImagesJMenuItem);
        this.createIconImagesJMenuItem.setText("Create Icon Image(s)");
        this.createIconImagesJMenuItem.addActionListener(new ImageToolJFrame_Anon_initComponents_14(this));
        this.processingJMenu.add(this.createIconImagesJMenuItem);
        this.mainJMenuBar.add(this.processingJMenu);
        setJMenuBar(this.mainJMenuBar);
        pack();
    }

    private function createStripImageJMenuItemActionPerformed(evt : ActionEvent) : Void {
        try {
            var imageUnifierJPanel : ImageUnifierJPanel = new ImageUnifierJPanel(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(imageUnifierJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = imageUnifierJPanel;
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "createStripImageJMenuItemActionPerformed", e);
        }
    }

    private function okJButtonActionPerformed(evt : ActionEvent) : Void {
        try {
            this.logUtil.putF("Starting", this, "okJButtonActionPerformed");
            final imageAnalysisResultsArray : haxe.ds.Vector<ImageAnalysisResults> = ImageAnalysis.getInstance().process(this.imageProcessorInput.getBufferedImageArray(), this.getColorRangeInterface());
            this.jPanel1.removeAll();
            this.jPanel1.add(new ImageAnalysisResultsJPanel(imageAnalysisResultsArray));
            this.jPanel1.updateUI();
            this.analysisActionJDialog.setVisible(false);
            ImageToolJFrame.imageProcessorInputCompositeInterface = null;
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "okJButtonActionPerformed", e);
        }
    }

    private function processingJMenuActionPerformed(evt : ActionEvent) : Void {
    }

    private function openImageJMenuItemActionPerformed(evt : ActionEvent) : Void {
        try {
            this.logUtil.putF("Starting", this, "openImageJMenuItemActionPerformed");
            this.fileJDialog.setVisible(true);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "openImageJMenuItemActionPerformed", e);
        }
    }

    public function onFiles(files : haxe.ds.Vector<File>) : Void {
        try {
            this.logUtil.putF("Reading " + files.length + " files.", this, "onFiles");
            Arrays.sort(files, new ImageToolJFrame_Anon_onFiles_1());
            final bufferedImageArray : haxe.ds.Vector<BufferedImage> = haxe.ds.Vector.fromArrayCopy([for (index in 0...files.length) null]);
            for (index in 0...files.length) {
                bufferedImageArray[index] = ImageIO.read(files[index]);
                if (bufferedImageArray[index] == null) {
                    throw new jre.lang.JavaException("Unable to read file: " + files[index].getPath());
                }
            }
            this.imageProcessorInput = new ImageProcessorInput(files, bufferedImageArray);
            this.fileJDialog.setVisible(false);
            if (ImageToolJFrame.imageProcessorInputCompositeInterface != null) {
                ImageToolJFrame.imageProcessorInputCompositeInterface.setImageProcessorInput(this.imageProcessorInput);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onFiles", e);
        }
    }

    private function fileJMenuActionPerformed(evt : ActionEvent) : Void {
    }

    private function analyzeJMenuItemActionPerformed(evt : ActionEvent) : Void {
        try {
            this.logUtil.putF("Starting", this, "analyzeJMenuItemActionPerformed");
            this.analysisActionJDialog.setVisible(true);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "analyzeJMenuItemActionPerformed", e);
        }
    }

    private function generateRotationSpriteJMenuItemActionPerformed(evt : ActionEvent) : Void {
        try {
            this.logUtil.putF("Starting", this, "generateRotationSpriteJMenuItemActionPerformed");
            var spriteImageJPanel : RotationSpriteImageJPanel = new RotationSpriteImageJPanel(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(spriteImageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = spriteImageJPanel;
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "generateRotationSpriteJMenuItemActionPerformed", e);
        }
    }

    private function generateSpriteSplitterMenuItemActionPerformed(evt : ActionEvent) : Void {
        try {
            this.logUtil.putF("Starting", this, "generateRotationSpriteJMenuItemActionPerformed");
            var imageJPanel : SpriteSplitterImageJPanel = new SpriteSplitterImageJPanel(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(imageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = imageJPanel;
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "generateRotationMenuItemActionPerformed", e);
        }
    }

    private function generateRotationMenuItemActionPerformed(evt : ActionEvent) : Void {
        try {
            this.logUtil.putF("Starting", this, "generateRotationSpriteJMenuItemActionPerformed");
            var rotationImageJPanel : RotationImageJPanel = new RotationImageJPanel(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(rotationImageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = rotationImageJPanel;
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "generateRotationMenuItemActionPerformed", e);
        }
    }

    private function scaleImagesJMenuItemActionPerformed(evt : ActionEvent) : Void {
        try {
            this.logUtil.putF(this.commonStrings.START, this, "scaleImagesJMenuItemActionPerformed");
            final resizeImageJPanel : ResizeImageJPanel = new ResizeImageJPanel(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(resizeImageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = resizeImageJPanel;
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "scaleImagesJMenuItemActionPerformed", e);
        }
    }

    private function createIconsJMenuItemActionPerformed(evt : ActionEvent) : Void {
        try {
            this.logUtil.putF(this.commonStrings.START, this, "createIconsJMenuItemActionPerformed");
            final createIconImagesJPanel : CreateIconImagesJPanel = new CreateIconImagesJPanel(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(createIconImagesJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = createIconImagesJPanel;
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "scaleImagesJMenuItemActionPerformed", e);
        }
    }

    private function canvasImagesJMenuItemActionPerformed(evt : ActionEvent) : Void {
        try {
            this.logUtil.putF(this.commonStrings.START, this, "canvasImagesJMenuItemActionPerformed");
            final resizeImageJPanel : CanvasImageJPanel = new CanvasImageJPanel(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(resizeImageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = resizeImageJPanel;
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "scaleImagesJMenuItemActionPerformed", e);
        }
    }

    private function generateMirrorSpriteMenuItemActionPerformed(evt : ActionEvent) : Void {
        try {
            this.logUtil.putF("Starting", this, "generateMirrorSpriteJMenuItemActionPerformed");
            var spriteImageJPanel : MirrorSpriteImageJPanel = new MirrorSpriteImageJPanel(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(spriteImageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = spriteImageJPanel;
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "generateMirrorSpriteJMenuItemActionPerformed", e);
        }
    }

    private function mirrorJMenuItemActionPerformed(evt : ActionEvent) : Void {
        try {
            this.logUtil.putF("Starting", this, "generateMirrorJMenuItemActionPerformed");
            var mirrorImageJPanel : MirrorImageJPanel = new MirrorImageJPanel(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(mirrorImageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = mirrorImageJPanel;
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "generateMirrorJMenuItemActionPerformed", e);
        }
    }

    private function getColorRangeInterface() : ColorRangeInterface {
        var colorRangeInterface : ColorRangeInterface = (cast new ColorRange() : ColorRangeInterface);
        colorRangeInterface.setMinRed(jre.lang.JavaObject.intValue(this.getMinRedJTextField().getText()));
        colorRangeInterface.setMaxRed(jre.lang.JavaObject.intValue(this.getMaxRedJTextField().getText()));
        colorRangeInterface.setMinGreen(jre.lang.JavaObject.intValue(this.getMinGreenJTextField().getText()));
        colorRangeInterface.setMaxGreen(jre.lang.JavaObject.intValue(this.getMaxGreenJTextField().getText()));
        colorRangeInterface.setMinBlue(jre.lang.JavaObject.intValue(this.getMinBlueJTextField().getText()));
        colorRangeInterface.setMaxBlue(jre.lang.JavaObject.intValue(this.getMaxBlueJTextField().getText()));
        return colorRangeInterface;
    }

    public function getMaxBlueJTextField() : JTextField {
        return this.maxBlueJTextField;
    }

    public function setMaxBlueJTextField(maxBlueJTextField : JTextField) : Void {
        // this.maxBlueJTextField = this.maxBlueJTextField; (assigns the value to itself)
    }

    public function getMaxGreenJTextField() : JTextField {
        return this.maxGreenJTextField;
    }

    public function setMaxGreenJTextField(maxGreenJTextField : JTextField) : Void {
        // this.maxGreenJTextField = this.maxGreenJTextField; (assigns the value to itself)
    }

    public function getMaxRedJTextField() : JTextField {
        return this.maxRedJTextField;
    }

    public function setMaxRedJTextField(maxRedJTextField : JTextField) : Void {
        // this.maxRedJTextField = this.maxRedJTextField; (assigns the value to itself)
    }

    public function getMinBlueJTextField() : JTextField {
        return this.minBlueJTextField;
    }

    public function setMinBlueJTextField(minBlueJTextField : JTextField) : Void {
        // this.minBlueJTextField = this.minBlueJTextField; (assigns the value to itself)
    }

    public function getMinGreenJTextField() : JTextField {
        return this.minGreenJTextField;
    }

    public function setMinGreenJTextField(minGreenJTextField : JTextField) : Void {
        // this.minGreenJTextField = this.minGreenJTextField; (assigns the value to itself)
    }

    public function getMinRedJTextField() : JTextField {
        return this.minRedJTextField;
    }

    public function setMinRedJTextField(minRedJTextField : JTextField) : Void {
        // this.minRedJTextField = this.minRedJTextField; (assigns the value to itself)
    }

    private var analysisActionJDialog : JDialog = null;
    private var analyzeJMenuItem : JMenuItem = null;
    private var blueJLabel : JLabel = null;
    private var colorRangeJLabel : JLabel = null;
    private var createStripImageJMenuItem : JMenuItem = null;
    private var fileJMenu : JMenu = null;
    private var generateSpriteSplitterMenuItem : JMenuItem = null;
    private var generateRotationMenuItem : JMenuItem = null;
    private var generateMirrorSpriteMenuItem : JMenuItem = null;
    private var generateRotationSpriteJMenuItem : JMenuItem = null;
    private var greenJLabel : JLabel = null;
    private var jPanel1 : JPanel = null;
    private var mainJMenuBar : JMenuBar = null;
    private var maxBlueJTextField : JTextField = null;
    private var maxGreenJTextField : JTextField = null;
    private var maxJLabel : JLabel = null;
    private var maxRedJTextField : JTextField = null;
    private var minBlueJTextField : JTextField = null;
    private var minGreenJTextField : JTextField = null;
    private var minJLabel : JLabel = null;
    private var minRedJTextField : JTextField = null;
    private var mirrorJMenuItem : JMenuItem = null;
    private var okJButton : JButton = null;
    private var openImageJMenuItem : JMenuItem = null;
    private var processingJMenu : JMenu = null;
    private var redJLabel : JLabel = null;
    private var scaleImagesJMenuItem : JMenuItem = null;
    private var canvasImagesJMenuItem : JMenuItem = null;
    private var createIconImagesJMenuItem : JMenuItem = null;
    private var titleJLabel : JLabel = null;
}

