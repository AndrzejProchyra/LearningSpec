Class {
	#name : 'ImdbFilm',
	#superclass : 'Object',
	#instVars : [
		'name',
		'year',
		'director'
	],
	#classInstVars : [
		'films'
	],
	#category : 'ImdbApp',
	#package : 'ImdbApp'
}

{ #category : 'adding' }
ImdbFilm class >> addFilm: aFilm [

	self films add: aFilm
]

{ #category : 'accessing' }
ImdbFilm class >> films [

	^ films ifNil: [ films := OrderedCollection new ]
]

{ #category : 'accessing' }
ImdbFilm >> director [

	^ director
]

{ #category : 'accessing' }
ImdbFilm >> director: anObject [

	director := anObject
]

{ #category : 'accessing' }
ImdbFilm >> name [

	^ name
]

{ #category : 'accessing' }
ImdbFilm >> name: anObject [

	name := anObject
]

{ #category : 'accessing' }
ImdbFilm >> year [

	^ year
]

{ #category : 'accessing' }
ImdbFilm >> year: anObject [

	year := anObject
]
