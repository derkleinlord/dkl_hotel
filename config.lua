Config = {}

Config.Debug = false

Config.Jobs = {
    ['opium_nights'] = {
        DisplayName = 'Opium Nights',
        ItemName = 'keycard_opium',
        DoorNamePrefix = 'opium_room_',
        StaffMetadataType = 'staff_access_opium',
        StaffCardLabel = 'Opium Nights Mitarbeiterkarte',
        StaffCardDescription = 'Gewährt Zugang zu allen Opium Nights Zimmern.',

        Reception = {
            coords = vector3(-720.89, -2260.55, 13.45),
            radius = 2.0
        },

        Rooms = {101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 201, 202, 203, 204, 205, 206, 207,
                 208, 209, 210, 211, 212, 213, 301, 302, 303, 304, 305, 306, 307, 308, 309, 310, 311, 312, 313, 401,
                 402, 403, 404, 405, 406, 407, 408, 409, 410, 411, 412, 413, 501, 502, 503, 504, 505, 506, 507, 508,
                 509, 510, 511, 512, 513 , 601, 602, 603, 604, 605, 606, 607, 608, 609, 610, 611, 612, 613},

        stashes = {
            ['opium_room_101'] = {
                Label = 'Opium Nights Zimmer 101',
                locations = {{
                    Coords = vector4(-694.97, -2266.92, 30.4, 87.93),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_102'] = {
                Label = 'Opium Nights Zimmer 102',
                locations = {{
                    Coords = vector4(-693.67, -2251.55, 30.4, 273.18),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_103'] = {
                Label = 'Opium Nights Zimmer 103',
                locations = {{
                    Coords = vector4(-685.27, -2266.92, 30.4, 89.97),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_104'] = {
                Label = 'Opium Nights Zimmer 104',
                locations = {{
                    Coords = vector4(-683.94, -2251.45, 30.4, 271.18),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_105'] = {
                Label = 'Opium Nights Zimmer 105',
                locations = {{
                    Coords = vector4(-675.5, -2266.99, 30.4, 92.65),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_106'] = {
                Label = 'Opium Nights Zimmer 106',
                locations = {{
                    Coords = vector4(-674.36, -2251.25, 30.4, 274.26),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_107'] = {
                Label = 'Opium Nights Zimmer 107',
                locations = {{
                    Coords = vector4(-747.05, -2266.89, 30.4, 96.49),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_108'] = {
                Label = 'Opium Nights Zimmer 108',
                locations = {{
                    Coords = vector4(-745.75, -2251.45, 30.4, 269.08),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_109'] = {
                Label = 'Opium Nights Zimmer 109',
                locations = {{
                    Coords = vector4(-756.73, -2267.11, 30.4, 87.76),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_110'] = {
                Label = 'Opium Nights Zimmer 110',
                locations = {{
                    Coords = vector4(-755.51, -2251.44, 30.4, 275.51),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_111'] = {
                Label = 'Opium Nights Zimmer 111',
                locations = {{
                    Coords = vector4(-766.38, -2266.75, 30.4, 107.45),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_112'] = {
                Label = 'Opium Nights Zimmer 112',
                locations = {{
                    Coords = vector4(-765.15, -2251.7, 30.4, 275.03),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_113'] = {
                Label = 'Opium Nights Penthouse 113',
                locations = {{
                    Coords = vector4(-721.96, -2317.64, 30.38, 265.8),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_201'] = {
                Label = 'Opium Nights Zimmer 201',
                locations = {{
                    Coords = vector4(-695.06, -2266.9, 39.35, 78.11),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_202'] = {
                Label = 'Opium Nights Zimmer 202',
                locations = {{
                    Coords = vector4(-693.6, -2251.54, 39.35, 272.97),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_203'] = {
                Label = 'Opium Nights Zimmer 203',
                locations = {{
                    Coords = vector4(-685.33, -2266.92, 39.35, 89.25),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_204'] = {
                Label = 'Opium Nights Zimmer 204',
                locations = {{
                    Coords = vector4(-683.93, -2251.44, 39.35, 270.71),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_205'] = {
                Label = 'Opium Nights Zimmer 205',
                locations = {{
                    Coords = vector4(-675.5, -2266.99, 39.34, 92.14),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_206'] = {
                Label = 'Opium Nights Zimmer 206',
                locations = {{
                    Coords = vector4(-674.26, -2251.56, 39.35, 272.22),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_207'] = {
                Label = 'Opium Nights Zimmer 207',
                locations = {{
                    Coords = vector4(-747.14, -2266.9, 39.35, 94.84),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_208'] = {
                Label = 'Opium Nights Zimmer 208',
                locations = {{
                    Coords = vector4(-745.74, -2251.45, 39.35, 270.11),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_209'] = {
                Label = 'Opium Nights Zimmer 209',
                locations = {{
                    Coords = vector4(-756.74, -2267.11, 39.34, 87.92),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_210'] = {
                Label = 'Opium Nights Zimmer 210',
                locations = {{
                    Coords = vector4(-755.41, -2251.43, 39.35, 272.77),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_211'] = {
                Label = 'Opium Nights Zimmer 211',
                locations = {{
                    Coords = vector4(-766.39, -2266.75, 39.34, 101.13),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_212'] = {
                Label = 'Opium Nights Zimmer 212',
                locations = {{
                    Coords = vector4(-765.14, -2251.7, 39.34, 272.81),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_213'] = {
                Label = 'Opium Nights Penthouse 213',
                locations = {{
                    Coords = vector4(-721.96, -2317.65, 39.33, 265.67),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_301'] = {
                Label = 'Opium Nights Zimmer 301',
                locations = {{
                    Coords = vector4(-695.05, -2266.9, 48.26, 84.78),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_302'] = {
                Label = 'Opium Nights Zimmer 302',
                locations = {{
                    Coords = vector4(-693.6, -2251.53, 48.26, 272.93),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_303'] = {
                Label = 'Opium Nights Zimmer 303',
                locations = {{
                    Coords = vector4(-685.33, -2266.92, 48.26, 89.19),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_304'] = {
                Label = 'Opium Nights Zimmer 304',
                locations = {{
                    Coords = vector4(-683.93, -2251.44, 48.26, 272.4),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_305'] = {
                Label = 'Opium Nights Zimmer 305',
                locations = {{
                    Coords = vector4(-675.6, -2267.0, 48.26, 91.74),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_306'] = {
                Label = 'Opium Nights Zimmer 306',
                locations = {{
                    Coords = vector4(-674.26, -2251.56, 48.26, 271.73),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_307'] = {
                Label = 'Opium Nights Zimmer 307',
                locations = {{
                    Coords = vector4(-747.13, -2266.9, 48.26, 95.34),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_308'] = {
                Label = 'Opium Nights Zimmer 308',
                locations = {{
                    Coords = vector4(-745.74, -2251.45, 48.26, 270.11),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_309'] = {
                Label = 'Opium Nights Zimmer 309',
                locations = {{
                    Coords = vector4(-756.75, -2267.11, 48.26, 87.92),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_310'] = {
                Label = 'Opium Nights Zimmer 310',
                locations = {{
                    Coords = vector4(-755.41, -2251.42, 48.26, 272.23),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_311'] = {
                Label = 'Opium Nights Zimmer 311',
                locations = {{
                    Coords = vector4(-766.49, -2266.79, 48.26, 101.13),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_312'] = {
                Label = 'Opium Nights Zimmer 312',
                locations = {{
                    Coords = vector4(-765.13, -2251.7, 48.26, 272.81),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_313'] = {
                Label = 'Opium Nights Penthouse 313',
                locations = {{
                    Coords = vector4(-721.96, -2317.65, 48.25, 265.31),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_401'] = {
                Label = 'Opium Nights Zimmer 401',
                locations = {{
                    Coords = vector4(-695.06, -2266.87, 57.04, 87.95),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_402'] = {
                Label = 'Opium Nights Zimmer 402',
                locations = {{
                    Coords = vector4(-693.6, -2251.52, 57.04, 273.28),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_403'] = {
                Label = 'Opium Nights Zimmer 403',
                locations = {{
                    Coords = vector4(-685.33, -2266.92, 57.04, 89.71),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_404'] = {
                Label = 'Opium Nights Zimmer 404',
                locations = {{
                    Coords = vector4(-683.93, -2251.44, 57.03, 274.53),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_405'] = {
                Label = 'Opium Nights Zimmer 405',
                locations = {{
                    Coords = vector4(-675.61, -2267.01, 57.04, 92.47),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_406'] = {
                Label = 'Opium Nights Zimmer 406',
                locations = {{
                    Coords = vector4(-674.26, -2251.56, 57.03, 271.93),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_407'] = {
                Label = 'Opium Nights Zimmer 407',
                locations = {{
                    Coords = vector4(-747.14, -2266.9, 57.03, 95.45),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_408'] = {
                Label = 'Opium Nights Zimmer 408',
                locations = {{
                    Coords = vector4(-745.73, -2251.45, 57.04, 270.11),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_409'] = {
                Label = 'Opium Nights Zimmer 409',
                locations = {{
                    Coords = vector4(-756.81, -2267.11, 57.03, 87.42),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_410'] = {
                Label = 'Opium Nights Zimmer 410',
                locations = {{
                    Coords = vector4(-755.41, -2251.41, 57.03, 273.01),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_411'] = {
                Label = 'Opium Nights Zimmer 411',
                locations = {{
                    Coords = vector4(-766.49, -2266.79, 57.04, 101.94),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_412'] = {
                Label = 'Opium Nights Zimmer 412',
                locations = {{
                    Coords = vector4(-765.08, -2251.69, 57.04, 271.17),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_413'] = {
                Label = 'Opium Nights Penthouse 413',
                locations = {{
                    Coords = vector4(-721.96, -2317.65, 57.02, 265.31),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_501'] = {
                Label = 'Opium Nights Zimmer 501',
                locations = {{
                    Coords = vector4(-695.06, -2266.89, 65.8, 95.05),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_502'] = {
                Label = 'Opium Nights Zimmer 502',
                locations = {{
                    Coords = vector4(-693.64, -2251.5, 65.8, 267.57),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_503'] = {
                Label = 'Opium Nights Zimmer 503',
                locations = {{
                    Coords = vector4(-685.33, -2266.92, 65.8, 89.7),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_504'] = {
                Label = 'Opium Nights Zimmer 504',
                locations = {{
                    Coords = vector4(-683.93, -2251.44, 65.8, 274.57),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_505'] = {
                Label = 'Opium Nights Zimmer 505',
                locations = {{
                    Coords = vector4(-675.61, -2267.02, 65.8, 94.98),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_506'] = {
                Label = 'Opium Nights Zimmer 506',
                locations = {{
                    Coords = vector4(-674.25, -2251.56, 65.81, 271.93),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_507'] = {
                Label = 'Opium Nights Zimmer 507',
                locations = {{
                    Coords = vector4(-747.14, -2266.92, 65.8, 94.88),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_508'] = {
                Label = 'Opium Nights Zimmer 508',
                locations = {{
                    Coords = vector4(-745.74, -2251.45, 65.8, 270.74),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_509'] = {
                Label = 'Opium Nights Zimmer 509',
                locations = {{
                    Coords = vector4(-756.8, -2267.11, 65.8, 92.7),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_510'] = {
                Label = 'Opium Nights Zimmer 510',
                locations = {{
                    Coords = vector4(-755.54, -2251.44, 65.8, 266.64),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_511'] = {
                Label = 'Opium Nights Zimmer 511',
                locations = {{
                    Coords = vector4(-766.49, -2266.79, 65.8, 101.94),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_512'] = {
                Label = 'Opium Nights Zimmer 512',
                locations = {{
                    Coords = vector4(-765.09, -2251.68, 65.8, 272.19),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_513'] = {
                Label = 'Opium Nights Penthouse 513',
                locations = {{
                    Coords = vector4(-721.96, -2317.65, 65.79, 265.84),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_601'] = {
                Label = 'Opium Nights Zimmer 601',
                locations = {{
                    Coords = vector4(-695.06, -2266.89, 74.56, 95.05),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_602'] = {
                Label = 'Opium Nights Zimmer 602',
                locations = {{
                    Coords = vector4(-693.64, -2251.5, 74.56, 267.57),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_603'] = {
                Label = 'Opium Nights Zimmer 603',
                locations = {{
                    Coords = vector4(-685.33, -2266.92, 74.56, 89.7),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_604'] = {
                Label = 'Opium Nights Zimmer 604',
                locations = {{
                    Coords = vector4(-683.93, -2251.44, 74.56, 274.57),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_605'] = {
                Label = 'Opium Nights Zimmer 605',
                locations = {{
                    Coords = vector4(-675.61, -2267.02, 74.56, 94.98),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_606'] = {
                Label = 'Opium Nights Zimmer 606',
                locations = {{
                    Coords = vector4(-674.25, -2251.56, 74.57, 271.93),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_607'] = {
                Label = 'Opium Nights Zimmer 607',
                locations = {{
                    Coords = vector4(-747.14, -2266.92, 74.56, 94.88),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_608'] = {
                Label = 'Opium Nights Zimmer 608',
                locations = {{
                    Coords = vector4(-745.74, -2251.45, 74.56, 270.74),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_609'] = {
                Label = 'Opium Nights Zimmer 609',
                locations = {{
                    Coords = vector4(-756.8, -2267.11, 74.56, 92.7),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_610'] = {
                Label = 'Opium Nights Zimmer 610',
                locations = {{
                    Coords = vector4(-755.54, -2251.44, 74.56, 266.64),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_611'] = {
                Label = 'Opium Nights Zimmer 611',
                locations = {{
                    Coords = vector4(-766.49, -2266.79, 74.56, 101.94),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_612'] = {
                Label = 'Opium Nights Zimmer 612',
                locations = {{
                    Coords = vector4(-765.09, -2251.68, 74.56, 272.19),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            },
            ['opium_room_613'] = {
                Label = 'Opium Nights Penthouse 613',
                locations = {{
                    Coords = vector4(-721.96, -2317.65, 74.55, 265.84),
                    Width = 2,
                    Height = 2
                }},
                Slots = 50,
                MaxWeight = 250000
            }
        }
    }
}
