extends Node2D

@export var ITEM_LABEL = "Bread"
@export var PROVINCE_NAME = "British Columbia"
@export var stats: Array = [
	0.0, # item output (kU/w)
	0.0, # item input  (kU/w)
	0.0, # item cost   ($/u)
	0.0, # item value  ($/u) -> maximum someone will spend on it
	0.0, # population  (millions)
	0.0, # producers   (people/100,000)
	0.0, # buyers      (%population)
	0.0  # item needed (kU/w)
]

func _ready() -> void:
	stats = Global.stats
	$RichTextLabel.text = """{0} output: {1}k units/week
{0} used: {2}k units/week
{0} needed: {8}k units/week
{0} cost: ${3}
{0} value: ${4}      ("value" is the maximum amount any person is willing to pay for this item.)
{9} population: {5} million people
{9} {0} maker pop.: {6} people/100k
{0} Amount of purchasers: {7}%
""".format(
	[
		ITEM_LABEL,
		stats[0],
		stats[1],
		stats[2],
		stats[3],
		stats[4],
		stats[5],
		stats[6],
		stats[7],
		PROVINCE_NAME
	]
)
