"""Validate the JSON Schema subset used by the orchestration decision contract.

No external dependency. Fail closed for unsupported schema keywords.
"""
import math


def validate(value, schema, path='$'):
    supported = {'type', 'properties', 'required', 'additionalProperties', 'items',
                 'enum', 'minimum', 'maximum', 'maxItems', 'anyOf'}
    if set(schema) - supported:
        raise ValueError('Unsupported decision schema keywords')
    def fail(message):
        raise ValueError(f'{path}: {message}')
    if 'anyOf' in schema:
        for candidate in schema['anyOf']:
            try:
                validate(value, candidate, path)
                return
            except ValueError:
                pass
        fail('no schema alternative matched')
    types = {'object': lambda v: isinstance(v, dict), 'array': lambda v: isinstance(v, list),
             'string': lambda v: isinstance(v, str), 'boolean': lambda v: type(v) is bool,
             'integer': lambda v: type(v) is int,
             'number': lambda v: type(v) in (int, float) and math.isfinite(v),
             'null': lambda v: v is None}
    if 'type' in schema and not types[schema['type']](value):
        fail('expected ' + schema['type'])
    if 'enum' in schema and value not in schema['enum']:
        fail('invalid enum value')
    for key, compare in (('minimum', lambda a, b: a >= b), ('maximum', lambda a, b: a <= b)):
        if key in schema and not compare(value, schema[key]):
            fail(key + ' violated')
    if isinstance(value, dict):
        if set(schema.get('required', [])) - value.keys():
            fail('missing required fields')
        props = schema.get('properties', {})
        if schema.get('additionalProperties') is False and value.keys() - props.keys():
            fail('unknown fields: ' + ', '.join(value.keys() - props.keys()))
        for name in value.keys() & props.keys():
            validate(value[name], props[name], path + '.' + name)
    if isinstance(value, list):
        if 'maxItems' in schema and len(value) > schema['maxItems']:
            fail('too many items')
        for item in value:
            validate(item, schema['items'], path + '[]')
