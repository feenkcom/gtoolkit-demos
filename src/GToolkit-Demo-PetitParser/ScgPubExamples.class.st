Class {
	#name : #ScgPubExamples,
	#superclass : #Object,
	#category : #'GToolkit-Demo-PetitParser-Examples'
}

{ #category : #examples }
ScgPubExamples >> fileWithStoreOnView [
	"Used in: GT Inspector  views for files"
	<gtExample>
	| scripter file |
	file := self jsonFile.
	scripter := BlScripter new.
	scripter element: (GtInspector createOn: file) maximized.
	scripter inspectorStep
		label: 'Select the Store on view';
		clickOnTabWithName: 'Store on';
		play.
	(scripter inspectorStep
		label: 'Open the source view';
		clickOnTabWithName: 'Store on')
		modifiers: BlKeyModifiers alt;
		play.
	^ scripter elementWithoutParent
]

{ #category : #examples }
ScgPubExamples >> jsonFile [
	<gtExample>
	<return: #FileLocator>
	| fileReference |
	fileReference := FileLocator gtResource / 'feenkcom' / 'gtoolkit-demos'
			/ 'data' / 'bibtex' / 'scg-pub.json'.
	self assert: fileReference exists.
	^ fileReference
]
