{
    'name': 'OM Hola Mundo',
    'version': '17.0.1.0.0',
    'summary': 'Módulo de ejemplo Hola Mundo',
    'description': 'Módulo de ejemplo que agrega un icono en el menú principal de Odoo.',
    'author': 'NN',
    'category': 'Extra Tools',
    'depends': [
    ],
    'data': [
        'views/menu.xml',
    ],
    'assets': {
        'web.assets_backend': [
            'om_hola_mundo/static/src/scss/om_hola_mundo.scss',
        ],
    },
    'images': [
        'static/description/icon.png',
    ],
    'installable': True,
    'application': True,
    'auto_install': False,
    'license': 'LGPL-3',
}
