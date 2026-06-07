Class {
	#name : 'ImdbFilmPresenter',
	#superclass : 'SpPresenter',
	#instVars : [
		'nameText',
		'directorText',
		'yearNumber'
	],
	#category : 'ImdbApp',
	#package : 'ImdbApp'
}

{ #category : 'transmission' }
ImdbFilmPresenter >> defaultInputPort [

	^ self inputModelPort
]

{ #category : 'layout' }
ImdbFilmPresenter >> defaultLayout [

	^ SpGridLayout build: [ :builder |
			  builder
				  beColumnNotHomogeneous;
				  column: 2 expand: true;
				  add: 'Name';
				  add: nameText;
				  nextRow;
				  add: 'Director';
				  add: directorText;
				  nextRow;
				  add: 'Year';
				  add: yearNumber ]
]

{ #category : 'accessing' }
ImdbFilmPresenter >> director [

	^ directorText text
]

{ #category : 'private' }
ImdbFilmPresenter >> editable: aBoolean [

	nameText editable: aBoolean.
	directorText editable: aBoolean.
	yearNumber editable: aBoolean
]

{ #category : 'initialization' }
ImdbFilmPresenter >> initializeDialogWindow: aDialogPresenter [

	super initializeDialogWindow: aDialogPresenter.
	aDialogPresenter centered
]

{ #category : 'initialization' }
ImdbFilmPresenter >> initializePresenters [

	nameText := self newTextInput.
	directorText := self newTextInput.
	yearNumber := self newNumberInput
		              rangeMinimum: 1900 maximum: Year current year;
		              yourself
]

{ #category : 'initialization' }
ImdbFilmPresenter >> initializeWindow: aWindowPresenter [

	super initializeWindow: aWindowPresenter.
	aWindowPresenter
		title: 'Film';
		initialExtent: 400 @ 250
]

{ #category : 'transmission' }
ImdbFilmPresenter >> inputModelPort [

	^ SpModelPort newPresenter: self
]

{ #category : 'accessing' }
ImdbFilmPresenter >> name [

	^ nameText text
]

{ #category : 'accessing - model' }
ImdbFilmPresenter >> setModel: aFilm [

	aFilm
		ifNil: [
				nameText text: ''.
				directorText text: ''.
				yearNumber number: '' ]
		ifNotNil: [
				nameText text: aFilm name.
				directorText text: aFilm director.
				yearNumber number: aFilm year ]
]

{ #category : 'accessing' }
ImdbFilmPresenter >> year [

	^ yearNumber text
]
