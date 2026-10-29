# LuaLS


---

# praxis

The top-level `praxis` namespace exposed as a global to every script.

It groups the libraries a filter script uses: `filter` for hooks and
actions, `lang` for classes and utilities, `log` for leveled logging, and
`net` for address and URI helpers.

## filter


```lua
praxis.filter
```

Filter hook support: the action a hook returns, plus the HTTP and TCP
context and filter types a script registers.

## lang


```lua
praxis.lang
```

The `praxis.lang` module: the class system, the base object, byte strings,
and value inspection.

## log


```lua
praxis.log
```

The `praxis.log` module: leveled logging plus value inspection through a
shared default logger.

The level functions accept a format string and its arguments, or any other
value, which is inspected instead.

## net


```lua
praxis.net
```

The `praxis.net` module: IP address and URI value types.


---

# praxis


```lua
praxis
```


---

# praxis.filter

Filter hook support: the action a hook returns, plus the HTTP and TCP
context and filter types a script registers.

## FilterAction


```lua
praxis.filter.FilterAction
```

The action a filter hook returns to steer request or connection handling.

Build one with the static constructors (`continue`, `reject`,
`terminal_response`, `streaming_terminal_response`, `release`, `body_done`)
rather than calling the constructor directly. A hook that returns nothing
is treated as `continue`.

## http


```lua
praxis.filter.http
```

The `praxis.filter.http` module: HTTP filter types and the registry a script
uses to register its filter.

## tcp


```lua
praxis.filter.tcp
```

The `praxis.filter.tcp` module: TCP filter types and the registry a script
uses to register its filter.


---

# praxis.filter.FilterAction

The action a filter hook returns to steer request or connection handling.

Build one with the static constructors (`continue`, `reject`,
`terminal_response`, `streaming_terminal_response`, `release`, `body_done`)
rather than calling the constructor directly. A hook that returns nothing
is treated as `continue`.

## BODY_DONE


```lua
"body_done"
```

## CONTINUE


```lua
"continue"
```

## REJECT


```lua
"reject"
```

## RELEASE


```lua
"release"
```

## STREAMING_TERMINAL_RESPONSE


```lua
"streaming_terminal_response"
```

## TERMINAL_RESPONSE


```lua
"terminal_response"
```

## __init


```lua
(method) praxis.filter.FilterAction:__init(kind?: string, value?: any)
```

Creates a filter action.

Prefer the static constructors; they set `kind` for you.

@*param* `kind` — action kind

@*param* `value` — action payload

## __log


```lua
(praxis.log.Log)?
```

A named logger with trace through error levels.

The host wires `error_impl`, `warn_impl`, `info_impl`, `debug_impl`, and
`trace_impl` to its tracing subsystem; without them, messages go to
standard output.

## __tostring


```lua
(method) praxis.lang.Object:__tostring()
  -> string
```

Returns the `to_string` representation, so `tostring(object)` and `pring(object)` works.

## body_done


```lua
function praxis.filter.FilterAction.body_done()
  -> praxis.filter.FilterAction
```

Signals that the current body chunk is the last one.

## continue


```lua
function praxis.filter.FilterAction.continue()
  -> praxis.filter.FilterAction
```

Lets the pipeline proceed to the next filter.

## get_class_name


```lua
(method) praxis.lang.Object:get_class_name()
  -> string
```

Returns the object's class name.

## get_log


```lua
(method) praxis.lang.Object:get_log()
  -> praxis.log.Log
```

Returns the object's logger, creating it on first use.

## kind


```lua
string
```

## reject


```lua
function praxis.filter.FilterAction.reject(rejection: integer)
  -> praxis.filter.FilterAction
```

Rejects the request with an HTTP status code.

@*param* `rejection` — HTTP status code, 100 through 599

## release


```lua
function praxis.filter.FilterAction.release()
  -> praxis.filter.FilterAction
```

Releases the request or connection without further filter processing.

## streaming_terminal_response


```lua
function praxis.filter.FilterAction.streaming_terminal_response(response: praxis.filter.http.Response)
  -> praxis.filter.FilterAction
```

Stops the request and returns `response` as a streamed terminal response.

## terminal_response


```lua
function praxis.filter.FilterAction.terminal_response(response: praxis.filter.http.Response)
  -> praxis.filter.FilterAction
```

Stops the request and returns `response` as the terminal response.

## to_string


```lua
(method) praxis.lang.Object:to_string(depth?: integer)
  -> string
```

Returns the object formatted as `ClassName@address{fields}`.

@*param* `depth` — field recursion depth, defaults to 1

## to_table


```lua
(method) praxis.lang.Object:to_table(depth?: integer)
  -> table
```

Returns a plain table of the object's fields, dropping private fields,
metatables, and functions.

@*param* `depth` — recursion depth; unbounded when omitted

## value


```lua
any
```


---

# praxis.filter.http

The `praxis.filter.http` module: HTTP filter types and the registry a script
uses to register its filter.

## BodyAccess


```lua
praxis.filter.http.BodyAccess
```

Declares whether a filter receives a request or response body, and whether
the body is required.

Build one with `none`, `read_only`, or `read_write`. The requirement only
matters for the read variants; it defaults to `optional`.

## BodyMode


```lua
praxis.filter.http.BodyMode
```

Declares how a filter wants the request or response body delivered.

`stream` passes chunks as they arrive, `stream_buffer` buffers up to an
optional byte limit, and `size_limit` requires a byte limit. Build one with
`stream`, `stream_buffer`, or `size_limit`.

## HeaderMap


```lua
praxis.filter.http.HeaderMap
```

A read-only view of an HTTP header map.

Header names are case-insensitive. A header that appears once is stored as
a string; a header that repeats is stored as a one-based list of strings.

## HttpFilter


```lua
praxis.filter.http.HttpFilter
```

The base HTTP filter. Scripts register a subclass or set hook functions
directly on the instance returned by `praxis.filter.http.get()`.

Every hook defaults to `continue`; the body access and mode methods default
to `BodyAccess.none()` and `BodyMode.stream()`.

## HttpFilterContext


```lua
praxis.filter.http.HttpFilterContext
```

The context an HTTP filter hook receives.

Each hook call gets a fresh instance, so edits a script makes to it are
discarded after the hook returns.

## Request


```lua
praxis.filter.http.Request
```

The request head passed to an HTTP filter hook.

## Response


```lua
praxis.filter.http.Response
```

The response head passed to an HTTP filter hook; nil before a response
exists.

## _filter


```lua
(praxis.filter.http.HttpFilter)?
```

The base HTTP filter. Scripts register a subclass or set hook functions
directly on the instance returned by `praxis.filter.http.get()`.

Every hook defaults to `continue`; the body access and mode methods default
to `BodyAccess.none()` and `BodyMode.stream()`.

## get


```lua
function praxis.filter.http.get()
  -> praxis.filter.http.HttpFilter
```

Returns the registered filter.

## set


```lua
function praxis.filter.http.set(filter?: praxis.filter.http.HttpFilter)
```

Registers `filter` as the filter whose hooks the pipeline calls.

Passing nil unregisters the filter; the pipeline then behaves as an empty
filter.


---

# praxis.filter.http.BodyAccess

Declares whether a filter receives a request or response body, and whether
the body is required.

Build one with `none`, `read_only`, or `read_write`. The requirement only
matters for the read variants; it defaults to `optional`.

## NONE


```lua
"none"
```

## OPTIONAL


```lua
"optional"
```

## READ_ONLY


```lua
"read_only"
```

## READ_WRITE


```lua
"read_write"
```

## REQUIRED


```lua
"required"
```

## __init


```lua
(method) praxis.filter.http.BodyAccess:__init(kind?: "none"|"read_only"|"read_write", requirement?: "optional"|"required")
```

Creates a body access declaration.

Prefer the static constructors.

@*param* `kind` — body access kind

@*param* `requirement` — whether the body must be present

```lua
kind:
    | "none"
    | "read_only"
    | "read_write"

requirement:
    | "optional"
    | "required"
```

## __log


```lua
(praxis.log.Log)?
```

A named logger with trace through error levels.

The host wires `error_impl`, `warn_impl`, `info_impl`, `debug_impl`, and
`trace_impl` to its tracing subsystem; without them, messages go to
standard output.

## __tostring


```lua
(method) praxis.lang.Object:__tostring()
  -> string
```

Returns the `to_string` representation, so `tostring(object)` and `pring(object)` works.

## get_class_name


```lua
(method) praxis.lang.Object:get_class_name()
  -> string
```

Returns the object's class name.

## get_log


```lua
(method) praxis.lang.Object:get_log()
  -> praxis.log.Log
```

Returns the object's logger, creating it on first use.

## kind


```lua
string
```

## none


```lua
function praxis.filter.http.BodyAccess.none()
  -> praxis.filter.http.BodyAccess
```

Declares that the filter does not receive the body.

## read_only


```lua
function praxis.filter.http.BodyAccess.read_only(requirement?: "optional"|"required")
  -> praxis.filter.http.BodyAccess
```

Declares that the filter reads the body without changing it.

@*param* `requirement` — whether the body must be present

```lua
requirement:
    | "optional"
    | "required"
```

## read_write


```lua
function praxis.filter.http.BodyAccess.read_write(requirement?: "optional"|"required")
  -> praxis.filter.http.BodyAccess
```

Declares that the filter may read and modify the body.

@*param* `requirement` — whether the body must be present

```lua
requirement:
    | "optional"
    | "required"
```

## requirement


```lua
string?
```

## to_string


```lua
(method) praxis.lang.Object:to_string(depth?: integer)
  -> string
```

Returns the object formatted as `ClassName@address{fields}`.

@*param* `depth` — field recursion depth, defaults to 1

## to_table


```lua
(method) praxis.lang.Object:to_table(depth?: integer)
  -> table
```

Returns a plain table of the object's fields, dropping private fields,
metatables, and functions.

@*param* `depth` — recursion depth; unbounded when omitted


---

# praxis.filter.http.BodyMode

Declares how a filter wants the request or response body delivered.

`stream` passes chunks as they arrive, `stream_buffer` buffers up to an
optional byte limit, and `size_limit` requires a byte limit. Build one with
`stream`, `stream_buffer`, or `size_limit`.

## SIZE_LIMIT


```lua
"size_limit"
```

## STREAM


```lua
"stream"
```

## STREAM_BUFFER


```lua
"stream_buffer"
```

## __init


```lua
(method) praxis.filter.http.BodyMode:__init(kind?: "size_limit"|"stream"|"stream_buffer", max_bytes?: integer)
```

Creates a body mode, validating `max_bytes`.

Prefer the static constructors.

@*param* `kind` — body mode kind

@*param* `max_bytes` — non-negative byte limit

```lua
kind:
    | "stream"
    | "stream_buffer"
    | "size_limit"
```

## __log


```lua
(praxis.log.Log)?
```

A named logger with trace through error levels.

The host wires `error_impl`, `warn_impl`, `info_impl`, `debug_impl`, and
`trace_impl` to its tracing subsystem; without them, messages go to
standard output.

## __tostring


```lua
(method) praxis.lang.Object:__tostring()
  -> string
```

Returns the `to_string` representation, so `tostring(object)` and `pring(object)` works.

## get_class_name


```lua
(method) praxis.lang.Object:get_class_name()
  -> string
```

Returns the object's class name.

## get_log


```lua
(method) praxis.lang.Object:get_log()
  -> praxis.log.Log
```

Returns the object's logger, creating it on first use.

## kind


```lua
string?
```

## max_bytes


```lua
integer?
```

## size_limit


```lua
function praxis.filter.http.BodyMode.size_limit(max_bytes: integer)
  -> praxis.filter.http.BodyMode
```

Streams body chunks after enforcing a `max_bytes` size limit.

@*param* `max_bytes` — non-negative size limit

## stream


```lua
function praxis.filter.http.BodyMode.stream()
  -> praxis.filter.http.BodyMode
```

Streams body chunks without buffering them.

## stream_buffer


```lua
function praxis.filter.http.BodyMode.stream_buffer(max_bytes?: integer)
  -> praxis.filter.http.BodyMode
```

Streams body chunks while buffering up to `max_bytes` bytes.

@*param* `max_bytes` — non-negative buffer limit; unlimited when omitted

## to_string


```lua
(method) praxis.lang.Object:to_string(depth?: integer)
  -> string
```

Returns the object formatted as `ClassName@address{fields}`.

@*param* `depth` — field recursion depth, defaults to 1

## to_table


```lua
(method) praxis.lang.Object:to_table(depth?: integer)
  -> table
```

Returns a plain table of the object's fields, dropping private fields,
metatables, and functions.

@*param* `depth` — recursion depth; unbounded when omitted


---

# praxis.filter.http.HeaderMap

A read-only view of an HTTP header map.

Header names are case-insensitive. A header that appears once is stored as
a string; a header that repeats is stored as a one-based list of strings.

## __init


```lua
(method) praxis.filter.http.HeaderMap:__init(headers?: table<string, string|string[]>)
```

Creates a header map.

@*param* `headers` — lower-cased header names to values

## __log


```lua
(praxis.log.Log)?
```

A named logger with trace through error levels.

The host wires `error_impl`, `warn_impl`, `info_impl`, `debug_impl`, and
`trace_impl` to its tracing subsystem; without them, messages go to
standard output.

## __tostring


```lua
(method) praxis.lang.Object:__tostring()
  -> string
```

Returns the `to_string` representation, so `tostring(object)` and `pring(object)` works.

## contains


```lua
(method) praxis.filter.http.HeaderMap:contains(name: string)
  -> boolean
```

Returns whether header `name` is present.

@*param* `name` — case-insensitive header name

## get


```lua
(method) praxis.filter.http.HeaderMap:get(name: string)
  -> string|string[]|nil
```

Returns the value of header `name`, or nil when it is absent.

A repeated header returns its one-based list of values.

@*param* `name` — case-insensitive header name

## get_all


```lua
(method) praxis.filter.http.HeaderMap:get_all(name: string)
  -> string[]
```

Returns every value of header `name` as a one-based list.

@*param* `name` — case-insensitive header name

## get_class_name


```lua
(method) praxis.lang.Object:get_class_name()
  -> string
```

Returns the object's class name.

## get_log


```lua
(method) praxis.lang.Object:get_log()
  -> praxis.log.Log
```

Returns the object's logger, creating it on first use.

## headers


```lua
table<string, string|string[]>
```

## to_string


```lua
(method) praxis.lang.Object:to_string(depth?: integer)
  -> string
```

Returns the object formatted as `ClassName@address{fields}`.

@*param* `depth` — field recursion depth, defaults to 1

## to_table


```lua
(method) praxis.lang.Object:to_table(depth?: integer)
  -> table
```

Returns a plain table of the object's fields, dropping private fields,
metatables, and functions.

@*param* `depth` — recursion depth; unbounded when omitted


---

# praxis.filter.http.HeaderPair

A `{ name, value }` header pair, one-based inside pair arrays.


---

# praxis.filter.http.HttpFilter

The base HTTP filter. Scripts register a subclass or set hook functions
directly on the instance returned by `praxis.filter.http.get()`.

Every hook defaults to `continue`; the body access and mode methods default
to `BodyAccess.none()` and `BodyMode.stream()`.

## __init


```lua
(method) praxis.filter.http.HttpFilter:__init()
```

Creates an HTTP filter with the default hook implementations.

## __log


```lua
(praxis.log.Log)?
```

A named logger with trace through error levels.

The host wires `error_impl`, `warn_impl`, `info_impl`, `debug_impl`, and
`trace_impl` to its tracing subsystem; without them, messages go to
standard output.

## __tostring


```lua
(method) praxis.lang.Object:__tostring()
  -> string
```

Returns the `to_string` representation, so `tostring(object)` and `pring(object)` works.

## get_class_name


```lua
(method) praxis.lang.Object:get_class_name()
  -> string
```

Returns the object's class name.

## get_log


```lua
(method) praxis.lang.Object:get_log()
  -> praxis.log.Log
```

Returns the object's logger, creating it on first use.

## on_request


```lua
(method) praxis.filter.http.HttpFilter:on_request(ctx: praxis.filter.http.HttpFilterContext)
  -> praxis.filter.FilterAction
```

Called once per request, before the request body is read.

## on_request_body


```lua
(method) praxis.filter.http.HttpFilter:on_request_body(ctx: praxis.filter.http.HttpFilterContext, body: praxis.lang.Bytes, end_of_stream: boolean)
  -> praxis.filter.FilterAction
```

Called for each request body chunk.

@*param* `body` — the body chunk

@*param* `end_of_stream` — whether this is the last chunk

## on_response


```lua
(method) praxis.filter.http.HttpFilter:on_response(ctx: praxis.filter.http.HttpFilterContext)
  -> praxis.filter.FilterAction
```

Called once per response, before the response body is read.

## on_response_body


```lua
(method) praxis.filter.http.HttpFilter:on_response_body(ctx: praxis.filter.http.HttpFilterContext, body: praxis.lang.Bytes, end_of_stream: boolean)
  -> praxis.filter.FilterAction
```

Called for each response body chunk.

@*param* `body` — the body chunk

@*param* `end_of_stream` — whether this is the last chunk

## request_body_access


```lua
(method) praxis.filter.http.HttpFilter:request_body_access()
  -> praxis.filter.http.BodyAccess
```

Returns how the filter wants the request body delivered.

## request_body_mode


```lua
(method) praxis.filter.http.HttpFilter:request_body_mode()
  -> praxis.filter.http.BodyMode
```

Returns how the filter wants the request body streamed.

## response_body_access


```lua
(method) praxis.filter.http.HttpFilter:response_body_access()
  -> praxis.filter.http.BodyAccess
```

Returns how the filter wants the response body delivered.

## response_body_mode


```lua
(method) praxis.filter.http.HttpFilter:response_body_mode()
  -> praxis.filter.http.BodyMode
```

Returns how the filter wants the response body streamed.

## to_string


```lua
(method) praxis.lang.Object:to_string(depth?: integer)
  -> string
```

Returns the object formatted as `ClassName@address{fields}`.

@*param* `depth` — field recursion depth, defaults to 1

## to_table


```lua
(method) praxis.lang.Object:to_table(depth?: integer)
  -> table
```

Returns a plain table of the object's fields, dropping private fields,
metatables, and functions.

@*param* `depth` — recursion depth; unbounded when omitted


---

# praxis.filter.http.HttpFilterContext

The context an HTTP filter hook receives.

Each hook call gets a fresh instance, so edits a script makes to it are
discarded after the hook returns.

## __init


```lua
(method) praxis.filter.http.HttpFilterContext:__init(fields?: praxis.filter.http.HttpFilterContext.Init)
```

Creates an HTTP filter context, filling in default body state.

## __log


```lua
(praxis.log.Log)?
```

A named logger with trace through error levels.

The host wires `error_impl`, `warn_impl`, `info_impl`, `debug_impl`, and
`trace_impl` to its tracing subsystem; without them, messages go to
standard output.

## __tostring


```lua
(method) praxis.lang.Object:__tostring()
  -> string
```

Returns the `to_string` representation, so `tostring(object)` and `pring(object)` works.

## buffered_request_body


```lua
praxis.lang.Bytes
```

A byte string wrapper passed to body hooks.

`data` is nil when there is no body; an empty body is `""`.

## client_addr


```lua
(praxis.net.IpAddr)?
```

An IP address as its textual form, without brackets for IPv6.

## cluster


```lua
string?
```

## extra_request_headers


```lua
{ [1]: string, [2]: string }[]
```

## get_class_name


```lua
(method) praxis.lang.Object:get_class_name()
  -> string
```

Returns the object's class name.

## get_log


```lua
(method) praxis.lang.Object:get_log()
  -> praxis.log.Log
```

Returns the object's logger, creating it on first use.

## request


```lua
praxis.filter.http.Request
```

The request head passed to an HTTP filter hook.

## request_body_bytes


```lua
integer
```

## request_body_mode


```lua
praxis.filter.http.BodyMode
```

Declares how a filter wants the request or response body delivered.

`stream` passes chunks as they arrive, `stream_buffer` buffers up to an
optional byte limit, and `size_limit` requires a byte limit. Build one with
`stream`, `stream_buffer`, or `size_limit`.

## request_headers_to_remove


```lua
string[]
```

## request_headers_to_set


```lua
{ [1]: string, [2]: string }[]
```

## response


```lua
praxis.filter.http.Response
```

The response head passed to an HTTP filter hook; nil before a response
exists.

## response_body_bytes


```lua
integer
```

## response_body_mode


```lua
praxis.filter.http.BodyMode
```

Declares how a filter wants the request or response body delivered.

`stream` passes chunks as they arrive, `stream_buffer` buffers up to an
optional byte limit, and `size_limit` requires a byte limit. Build one with
`stream`, `stream_buffer`, or `size_limit`.

## to_string


```lua
(method) praxis.lang.Object:to_string(depth?: integer)
  -> string
```

Returns the object formatted as `ClassName@address{fields}`.

@*param* `depth` — field recursion depth, defaults to 1

## to_table


```lua
(method) praxis.lang.Object:to_table(depth?: integer)
  -> table
```

Returns a plain table of the object's fields, dropping private fields,
metatables, and functions.

@*param* `depth` — recursion depth; unbounded when omitted


---

# praxis.filter.http.HttpFilterContext.Init

Fields accepted by the `HttpFilterContext` constructor.

## buffered_request_body


```lua
(praxis.lang.Bytes)?
```

A byte string wrapper passed to body hooks.

`data` is nil when there is no body; an empty body is `""`.

## client_addr


```lua
(praxis.net.IpAddr)?
```

An IP address as its textual form, without brackets for IPv6.

## cluster


```lua
string?
```

## extra_request_headers


```lua
{ [1]: string, [2]: string }[]?
```

## request


```lua
(praxis.filter.http.Request)?
```

The request head passed to an HTTP filter hook.

## request_body_bytes


```lua
integer?
```

## request_body_mode


```lua
(praxis.filter.http.BodyMode)?
```

Declares how a filter wants the request or response body delivered.

`stream` passes chunks as they arrive, `stream_buffer` buffers up to an
optional byte limit, and `size_limit` requires a byte limit. Build one with
`stream`, `stream_buffer`, or `size_limit`.

## request_headers_to_remove


```lua
string[]?
```

## request_headers_to_set


```lua
{ [1]: string, [2]: string }[]?
```

## response


```lua
(praxis.filter.http.Response)?
```

The response head passed to an HTTP filter hook; nil before a response
exists.

## response_body_bytes


```lua
integer?
```

## response_body_mode


```lua
(praxis.filter.http.BodyMode)?
```

Declares how a filter wants the request or response body delivered.

`stream` passes chunks as they arrive, `stream_buffer` buffers up to an
optional byte limit, and `size_limit` requires a byte limit. Build one with
`stream`, `stream_buffer`, or `size_limit`.


---

# praxis.filter.http.Request

The request head passed to an HTTP filter hook.

## __init


```lua
(method) praxis.filter.http.Request:__init(headers: praxis.filter.http.HeaderMap, method: string, uri: praxis.net.Uri)
```

Creates a request handle.

@*param* `headers` — request headers

@*param* `method` — request method

@*param* `uri` — request URI

## __log


```lua
(praxis.log.Log)?
```

A named logger with trace through error levels.

The host wires `error_impl`, `warn_impl`, `info_impl`, `debug_impl`, and
`trace_impl` to its tracing subsystem; without them, messages go to
standard output.

## __tostring


```lua
(method) praxis.lang.Object:__tostring()
  -> string
```

Returns the `to_string` representation, so `tostring(object)` and `pring(object)` works.

## get_class_name


```lua
(method) praxis.lang.Object:get_class_name()
  -> string
```

Returns the object's class name.

## get_log


```lua
(method) praxis.lang.Object:get_log()
  -> praxis.log.Log
```

Returns the object's logger, creating it on first use.

## headers


```lua
praxis.filter.http.HeaderMap
```

A read-only view of an HTTP header map.

Header names are case-insensitive. A header that appears once is stored as
a string; a header that repeats is stored as a one-based list of strings.

## method


```lua
string
```

## to_string


```lua
(method) praxis.lang.Object:to_string(depth?: integer)
  -> string
```

Returns the object formatted as `ClassName@address{fields}`.

@*param* `depth` — field recursion depth, defaults to 1

## to_table


```lua
(method) praxis.lang.Object:to_table(depth?: integer)
  -> table
```

Returns a plain table of the object's fields, dropping private fields,
metatables, and functions.

@*param* `depth` — recursion depth; unbounded when omitted

## uri


```lua
praxis.net.Uri
```

The request URI split into its parts.

`host` keeps an IPv6 literal's brackets and `port` is nil when the
authority names none.


---

# praxis.filter.http.Response

The response head passed to an HTTP filter hook; nil before a response
exists.

## __init


```lua
(method) praxis.filter.http.Response:__init(headers: praxis.filter.http.HeaderMap, status: integer)
```

Creates a response handle.

@*param* `headers` — response headers

@*param* `status` — response status code

## __log


```lua
(praxis.log.Log)?
```

A named logger with trace through error levels.

The host wires `error_impl`, `warn_impl`, `info_impl`, `debug_impl`, and
`trace_impl` to its tracing subsystem; without them, messages go to
standard output.

## __tostring


```lua
(method) praxis.lang.Object:__tostring()
  -> string
```

Returns the `to_string` representation, so `tostring(object)` and `pring(object)` works.

## get_class_name


```lua
(method) praxis.lang.Object:get_class_name()
  -> string
```

Returns the object's class name.

## get_log


```lua
(method) praxis.lang.Object:get_log()
  -> praxis.log.Log
```

Returns the object's logger, creating it on first use.

## headers


```lua
praxis.filter.http.HeaderMap
```

A read-only view of an HTTP header map.

Header names are case-insensitive. A header that appears once is stored as
a string; a header that repeats is stored as a one-based list of strings.

## status


```lua
integer
```

## to_string


```lua
(method) praxis.lang.Object:to_string(depth?: integer)
  -> string
```

Returns the object formatted as `ClassName@address{fields}`.

@*param* `depth` — field recursion depth, defaults to 1

## to_table


```lua
(method) praxis.lang.Object:to_table(depth?: integer)
  -> table
```

Returns a plain table of the object's fields, dropping private fields,
metatables, and functions.

@*param* `depth` — recursion depth; unbounded when omitted


---

# praxis.filter.tcp

The `praxis.filter.tcp` module: TCP filter types and the registry a script
uses to register its filter.

## TcpFilter


```lua
praxis.filter.tcp.TcpFilter
```

The base TCP filter. Scripts register a subclass or set hook functions
directly on the instance returned by `praxis.filter.tcp.get()`.

Both hooks default to `continue`.

## TcpFilterContext


```lua
praxis.filter.tcp.TcpFilterContext
```

The context a TCP filter hook receives.

Each hook call gets a fresh instance, so edits a script makes to it are
discarded after the hook returns.

## TcpLoadSelection


```lua
praxis.filter.tcp.TcpLoadSelection
```

The load-balancer selection made for a TCP connection.

## _filter


```lua
(praxis.filter.tcp.TcpFilter)?
```

The base TCP filter. Scripts register a subclass or set hook functions
directly on the instance returned by `praxis.filter.tcp.get()`.

Both hooks default to `continue`.

## get


```lua
function praxis.filter.tcp.get()
  -> praxis.filter.tcp.TcpFilter
```

Returns the registered filter.

## set


```lua
function praxis.filter.tcp.set(filter?: praxis.filter.tcp.TcpFilter)
```

Registers `filter` as the filter whose hooks the pipeline calls.

Passing nil unregisters the filter; the pipeline then behaves as an empty
filter.


---

# praxis.filter.tcp.TcpFilter

The base TCP filter. Scripts register a subclass or set hook functions
directly on the instance returned by `praxis.filter.tcp.get()`.

Both hooks default to `continue`.

## __init


```lua
(method) praxis.filter.tcp.TcpFilter:__init()
```

Creates a TCP filter with the default hook implementations.

## __log


```lua
(praxis.log.Log)?
```

A named logger with trace through error levels.

The host wires `error_impl`, `warn_impl`, `info_impl`, `debug_impl`, and
`trace_impl` to its tracing subsystem; without them, messages go to
standard output.

## __tostring


```lua
(method) praxis.lang.Object:__tostring()
  -> string
```

Returns the `to_string` representation, so `tostring(object)` and `pring(object)` works.

## get_class_name


```lua
(method) praxis.lang.Object:get_class_name()
  -> string
```

Returns the object's class name.

## get_log


```lua
(method) praxis.lang.Object:get_log()
  -> praxis.log.Log
```

Returns the object's logger, creating it on first use.

## on_connect


```lua
(method) praxis.filter.tcp.TcpFilter:on_connect(ctx: praxis.filter.tcp.TcpFilterContext)
  -> praxis.filter.FilterAction
```

Called when a downstream client connects.

## on_disconnect


```lua
(method) praxis.filter.tcp.TcpFilter:on_disconnect(ctx: praxis.filter.tcp.TcpFilterContext)
  -> praxis.filter.FilterAction
```

Called when a downstream client disconnects. The returned action is
ignored.

## to_string


```lua
(method) praxis.lang.Object:to_string(depth?: integer)
  -> string
```

Returns the object formatted as `ClassName@address{fields}`.

@*param* `depth` — field recursion depth, defaults to 1

## to_table


```lua
(method) praxis.lang.Object:to_table(depth?: integer)
  -> table
```

Returns a plain table of the object's fields, dropping private fields,
metatables, and functions.

@*param* `depth` — recursion depth; unbounded when omitted


---

# praxis.filter.tcp.TcpFilterContext

The context a TCP filter hook receives.

Each hook call gets a fresh instance, so edits a script makes to it are
discarded after the hook returns.

## __init


```lua
(method) praxis.filter.tcp.TcpFilterContext:__init(fields?: praxis.filter.tcp.TcpFilterContext.Init)
```

Creates a TCP filter context, filling in empty addresses and zero counters.

## __log


```lua
(praxis.log.Log)?
```

A named logger with trace through error levels.

The host wires `error_impl`, `warn_impl`, `info_impl`, `debug_impl`, and
`trace_impl` to its tracing subsystem; without them, messages go to
standard output.

## __tostring


```lua
(method) praxis.lang.Object:__tostring()
  -> string
```

Returns the `to_string` representation, so `tostring(object)` and `pring(object)` works.

## bytes_in


```lua
integer
```

## bytes_out


```lua
integer
```

## cluster


```lua
string?
```

## connect_time


```lua
number
```

fractional Unix-epoch seconds

## get_class_name


```lua
(method) praxis.lang.Object:get_class_name()
  -> string
```

Returns the object's class name.

## get_log


```lua
(method) praxis.lang.Object:get_log()
  -> praxis.log.Log
```

Returns the object's logger, creating it on first use.

## lb_selection


```lua
(praxis.filter.tcp.TcpLoadSelection)?
```

The load-balancer selection made for a TCP connection.

## local_addr


```lua
string
```

## remote_addr


```lua
string
```

## sni


```lua
string?
```

## to_string


```lua
(method) praxis.lang.Object:to_string(depth?: integer)
  -> string
```

Returns the object formatted as `ClassName@address{fields}`.

@*param* `depth` — field recursion depth, defaults to 1

## to_table


```lua
(method) praxis.lang.Object:to_table(depth?: integer)
  -> table
```

Returns a plain table of the object's fields, dropping private fields,
metatables, and functions.

@*param* `depth` — recursion depth; unbounded when omitted

## upstream_addr


```lua
string?
```


---

# praxis.filter.tcp.TcpFilterContext.Init

Fields accepted by the `TcpFilterContext` constructor.

## bytes_in


```lua
integer?
```

## bytes_out


```lua
integer?
```

## cluster


```lua
string?
```

## connect_time


```lua
number?
```

## lb_selection


```lua
(praxis.filter.tcp.TcpLoadSelection)?
```

The load-balancer selection made for a TCP connection.

## local_addr


```lua
string?
```

## remote_addr


```lua
string?
```

## sni


```lua
string?
```

## upstream_addr


```lua
string?
```


---

# praxis.filter.tcp.TcpLoadSelection

The load-balancer selection made for a TCP connection.

## __init


```lua
(method) praxis.filter.tcp.TcpLoadSelection:__init(cluster?: string, endpoint?: string)
```

Creates a load-balancer selection.

@*param* `cluster` — selected cluster

@*param* `endpoint` — selected endpoint

## __log


```lua
(praxis.log.Log)?
```

A named logger with trace through error levels.

The host wires `error_impl`, `warn_impl`, `info_impl`, `debug_impl`, and
`trace_impl` to its tracing subsystem; without them, messages go to
standard output.

## __tostring


```lua
(method) praxis.lang.Object:__tostring()
  -> string
```

Returns the `to_string` representation, so `tostring(object)` and `pring(object)` works.

## cluster


```lua
string?
```

## endpoint


```lua
string?
```

## get_class_name


```lua
(method) praxis.lang.Object:get_class_name()
  -> string
```

Returns the object's class name.

## get_log


```lua
(method) praxis.lang.Object:get_log()
  -> praxis.log.Log
```

Returns the object's logger, creating it on first use.

## to_string


```lua
(method) praxis.lang.Object:to_string(depth?: integer)
  -> string
```

Returns the object formatted as `ClassName@address{fields}`.

@*param* `depth` — field recursion depth, defaults to 1

## to_table


```lua
(method) praxis.lang.Object:to_table(depth?: integer)
  -> table
```

Returns a plain table of the object's fields, dropping private fields,
metatables, and functions.

@*param* `depth` — recursion depth; unbounded when omitted


---

# praxis.lang

The `praxis.lang` module: the class system, the base object, byte strings,
and value inspection.

## Bytes


```lua
praxis.lang.Bytes
```

A byte string wrapper passed to body hooks.

`data` is nil when there is no body; an empty body is `""`.

## Class


```lua
praxis.lang.Class
```

The bundled `classy` class library, re-exported as `praxis.lang.Class`.

Call it to create a class: `Class("MyClass", Parent)`. Calling the resulting
class creates an instance and runs its `__init`.

Annotate a class with `---@overload fun(arg1?: T1, arg2?: T2): X` rather
than `---@operator call(...)`: editors only check and complete constructor
arguments for overloads.

## Inspect


```lua
praxis.lang.Inspect
```

The bundled `inspect.lua` library, re-exported as `praxis.lang.Inspect`.

It renders Lua values as human-readable strings. `KEY` marks a table's keys
and `METATABLE` marks its metatable in the output.

## Object


```lua
praxis.lang.Object
```

The root class for every Praxis value type.

It supplies logging, class-name lookup, and table/string conversion.

## inspect


```lua
fun(value: any, options?: table):string
```


---

# praxis.lang.Bytes

A byte string wrapper passed to body hooks.

`data` is nil when there is no body; an empty body is `""`.

## __init


```lua
(method) praxis.lang.Bytes:__init(data?: string)
```

Creates a byte string.

@*param* `data` — the bytes; nil when there is no body

## __log


```lua
(praxis.log.Log)?
```

A named logger with trace through error levels.

The host wires `error_impl`, `warn_impl`, `info_impl`, `debug_impl`, and
`trace_impl` to its tracing subsystem; without them, messages go to
standard output.

## __tostring


```lua
(method) praxis.lang.Object:__tostring()
  -> string
```

Returns the `to_string` representation, so `tostring(object)` and `pring(object)` works.

## data


```lua
string?
```

## get_class_name


```lua
(method) praxis.lang.Object:get_class_name()
  -> string
```

Returns the object's class name.

## get_log


```lua
(method) praxis.lang.Object:get_log()
  -> praxis.log.Log
```

Returns the object's logger, creating it on first use.

## is_empty


```lua
(method) praxis.lang.Bytes:is_empty()
  -> boolean
```

Returns whether the data is nil or empty.

## is_nil


```lua
(method) praxis.lang.Bytes:is_nil()
  -> boolean
```

Returns whether the data is nil.

## is_utf8


```lua
(method) praxis.lang.Bytes:is_utf8()
  -> boolean
```

Returns whether the data is valid UTF-8.

## len


```lua
(method) praxis.lang.Bytes:len()
  -> integer
```

Returns the byte length, or -1 when the data is nil.

## to_string


```lua
(method) praxis.lang.Object:to_string(depth?: integer)
  -> string
```

Returns the object formatted as `ClassName@address{fields}`.

@*param* `depth` — field recursion depth, defaults to 1

## to_table


```lua
(method) praxis.lang.Object:to_table(depth?: integer)
  -> table
```

Returns a plain table of the object's fields, dropping private fields,
metatables, and functions.

@*param* `depth` — recursion depth; unbounded when omitted

## utf8_len


```lua
(method) praxis.lang.Bytes:utf8_len()
  -> integer
```

Returns the UTF-8 character count, or -1 when the data is nil or invalid
UTF-8.


---

# praxis.lang.Class

The bundled `classy` class library, re-exported as `praxis.lang.Class`.

Call it to create a class: `Class("MyClass", Parent)`. Calling the resulting
class creates an instance and runs its `__init`.

Annotate a class with `---@overload fun(arg1?: T1, arg2?: T2): X` rather
than `---@operator call(...)`: editors only check and complete constructor
arguments for overloads.

## cast


```lua
fun(o: table, newcls: any):table
```

## delegate


```lua
fun(cls: any, field: string, ...any):any
```

## is_a


```lua
fun(oc?: any, cls: any):integer?
```

## multimethod


```lua
fun(...any):function
```

## name


```lua
fun(oc?: any):string?
```

## of


```lua
fun(o?: any):any
```

## overload


```lua
fun(f: function, ...any)
```


---

# praxis.lang.Inspect

The bundled `inspect.lua` library, re-exported as `praxis.lang.Inspect`.

It renders Lua values as human-readable strings. `KEY` marks a table's keys
and `METATABLE` marks its metatable in the output.

## KEY


```lua
any
```

## METATABLE


```lua
any
```

## Options


```lua
table
```

## _DESCRIPTION


```lua
string
```

## _LICENSE


```lua
string
```

## _URL


```lua
string
```

## _VERSION


```lua
string
```

## inspect


```lua
fun(value: any, options?: table):string
```


---

# praxis.lang.Object

The root class for every Praxis value type.

It supplies logging, class-name lookup, and table/string conversion.

## __init


```lua
(method) praxis.lang.Object:__init()
```

 It's always a good practice for subclasses to call their parent's init function
 ParentClass.__init(self, <any args>)
Initializes a new object. Subclasses call their parent's `__init` here.

## __log


```lua
(praxis.log.Log)?
```

A named logger with trace through error levels.

The host wires `error_impl`, `warn_impl`, `info_impl`, `debug_impl`, and
`trace_impl` to its tracing subsystem; without them, messages go to
standard output.

## __tostring


```lua
(method) praxis.lang.Object:__tostring()
  -> string
```

Returns the `to_string` representation, so `tostring(object)` and `pring(object)` works.

## get_class_name


```lua
(method) praxis.lang.Object:get_class_name()
  -> string
```

Returns the object's class name.

## get_log


```lua
(method) praxis.lang.Object:get_log()
  -> praxis.log.Log
```

Returns the object's logger, creating it on first use.

## to_string


```lua
(method) praxis.lang.Object:to_string(depth?: integer)
  -> string
```

Returns the object formatted as `ClassName@address{fields}`.

@*param* `depth` — field recursion depth, defaults to 1

## to_table


```lua
(method) praxis.lang.Object:to_table(depth?: integer)
  -> table
```

Returns a plain table of the object's fields, dropping private fields,
metatables, and functions.

@*param* `depth` — recursion depth; unbounded when omitted


---

# praxis.log

The `praxis.log` module: leveled logging plus value inspection through a
shared default logger.

The level functions accept a format string and its arguments, or any other
value, which is inspected instead.

## Log


```lua
praxis.log.Log
```

A named logger with trace through error levels.

The host wires `error_impl`, `warn_impl`, `info_impl`, `debug_impl`, and
`trace_impl` to its tracing subsystem; without them, messages go to
standard output.

## debug


```lua
function praxis.log.debug(o: any, ...any)
```

Logs at the debug level.

@*param* `o` — format string or value to inspect

@*param* `...` — format arguments

## error


```lua
function praxis.log.error(o: any, ...any)
```

Logs at the error level.

@*param* `o` — format string or value to inspect

@*param* `...` — format arguments

## info


```lua
function praxis.log.info(o: any, ...any)
```

Logs at the info level.

@*param* `o` — format string or value to inspect

@*param* `...` — format arguments

## inspect


```lua
function praxis.log.inspect(o: any)
  -> string
```

Formats `o` for logging.

## trace


```lua
function praxis.log.trace(o: any, ...any)
```

Logs at the trace level.

@*param* `o` — format string or value to inspect

@*param* `...` — format arguments

## warn


```lua
function praxis.log.warn(o: any, ...any)
```

Logs at the warn level.

@*param* `o` — format string or value to inspect

@*param* `...` — format arguments


---

# praxis.log.Log

A named logger with trace through error levels.

The host wires `error_impl`, `warn_impl`, `info_impl`, `debug_impl`, and
`trace_impl` to its tracing subsystem; without them, messages go to
standard output.

## __init


```lua
(method) praxis.log.Log:__init(name?: string)
```

Creates a logger, defaulting its name to `praxis.log.Log`.

@*param* `name` — logger name

## __log


```lua
(praxis.log.Log)?
```

A named logger with trace through error levels.

The host wires `error_impl`, `warn_impl`, `info_impl`, `debug_impl`, and
`trace_impl` to its tracing subsystem; without them, messages go to
standard output.

## __tostring


```lua
(method) praxis.lang.Object:__tostring()
  -> string
```

Returns the `to_string` representation, so `tostring(object)` and `pring(object)` works.

## debug


```lua
(method) praxis.log.Log:debug(o: any, ...any)
```

Logs at the debug level.

@*param* `o` — format string or value to inspect

@*param* `...` — format arguments

## debug_impl


```lua
fun(log_name: string, msg: string)?
```

## error


```lua
(method) praxis.log.Log:error(o: any, ...any)
```

Logs at the error level.

@*param* `o` — format string or value to inspect

@*param* `...` — format arguments

## error_impl


```lua
fun(log_name: string, msg: string)?
```

## get_class_name


```lua
(method) praxis.lang.Object:get_class_name()
  -> string
```

Returns the object's class name.

## get_log


```lua
(method) praxis.lang.Object:get_log()
  -> praxis.log.Log
```

Returns the object's logger, creating it on first use.

## info


```lua
(method) praxis.log.Log:info(o: any, ...any)
```

Logs at the info level.

@*param* `o` — format string or value to inspect

@*param* `...` — format arguments

## info_impl


```lua
fun(log_name: string, msg: string)?
```

## inspect


```lua
(method) praxis.log.Log:inspect(o: any)
  -> string
```

Formats `o` for logging.

## name


```lua
string
```

## to_string


```lua
(method) praxis.lang.Object:to_string(depth?: integer)
  -> string
```

Returns the object formatted as `ClassName@address{fields}`.

@*param* `depth` — field recursion depth, defaults to 1

## to_table


```lua
(method) praxis.lang.Object:to_table(depth?: integer)
  -> table
```

Returns a plain table of the object's fields, dropping private fields,
metatables, and functions.

@*param* `depth` — recursion depth; unbounded when omitted

## trace


```lua
(method) praxis.log.Log:trace(o: any, ...any)
```

Logs at the trace level.

@*param* `o` — format string or value to inspect

@*param* `...` — format arguments

## trace_impl


```lua
fun(log_name: string, msg: string)?
```

## warn


```lua
(method) praxis.log.Log:warn(o: any, ...any)
```

Logs at the warn level.

@*param* `o` — format string or value to inspect

@*param* `...` — format arguments

## warn_impl


```lua
fun(log_name: string, msg: string)?
```


---

# praxis.net

The `praxis.net` module: IP address and URI value types.

## IpAddr


```lua
praxis.net.IpAddr
```

An IP address as its textual form, without brackets for IPv6.

## Uri


```lua
praxis.net.Uri
```

The request URI split into its parts.

`host` keeps an IPv6 literal's brackets and `port` is nil when the
authority names none.


---

# praxis.net.IpAddr

An IP address as its textual form, without brackets for IPv6.

## __init


```lua
(method) praxis.net.IpAddr:__init(address: string)
```

Creates an IP address, validating the address string.

@*param* `address` — textual address, without brackets for IPv6

## __log


```lua
(praxis.log.Log)?
```

A named logger with trace through error levels.

The host wires `error_impl`, `warn_impl`, `info_impl`, `debug_impl`, and
`trace_impl` to its tracing subsystem; without them, messages go to
standard output.

## __tostring


```lua
(method) praxis.lang.Object:__tostring()
  -> string
```

Returns the `to_string` representation, so `tostring(object)` and `pring(object)` works.

## address


```lua
string
```

## get_class_name


```lua
(method) praxis.lang.Object:get_class_name()
  -> string
```

Returns the object's class name.

## get_log


```lua
(method) praxis.lang.Object:get_log()
  -> praxis.log.Log
```

Returns the object's logger, creating it on first use.

## is_v4


```lua
(method) praxis.net.IpAddr:is_v4()
  -> boolean
```

Returns whether the address is IPv4.

## is_v6


```lua
(method) praxis.net.IpAddr:is_v6()
  -> boolean
```

Returns whether the address is IPv6.

## to_string


```lua
(method) praxis.lang.Object:to_string(depth?: integer)
  -> string
```

Returns the object formatted as `ClassName@address{fields}`.

@*param* `depth` — field recursion depth, defaults to 1

## to_table


```lua
(method) praxis.lang.Object:to_table(depth?: integer)
  -> table
```

Returns a plain table of the object's fields, dropping private fields,
metatables, and functions.

@*param* `depth` — recursion depth; unbounded when omitted

## version


```lua
(method) praxis.net.IpAddr:version()
  -> "v4"|"v6"
```

Returns "v4" or "v6" based on whether the address contains a colon.

```lua
return #1:
    | "v4"
    | "v6"
```


---

# praxis.net.Uri

The request URI split into its parts.

`host` keeps an IPv6 literal's brackets and `port` is nil when the
authority names none.

## __init


```lua
(method) praxis.net.Uri:__init(scheme?: string, host?: string, port?: integer, path?: string, query?: string)
```

Creates a URI.

@*param* `scheme` — URI scheme

@*param* `host` — authority host, keeping an IPv6 literal's brackets

@*param* `port` — authority port; nil when the authority names none

@*param* `path` — URI path

@*param* `query` — URI query, without the leading `?`

## __log


```lua
(praxis.log.Log)?
```

A named logger with trace through error levels.

The host wires `error_impl`, `warn_impl`, `info_impl`, `debug_impl`, and
`trace_impl` to its tracing subsystem; without them, messages go to
standard output.

## __tostring


```lua
(method) praxis.lang.Object:__tostring()
  -> string
```

Returns the `to_string` representation, so `tostring(object)` and `pring(object)` works.

## get_class_name


```lua
(method) praxis.lang.Object:get_class_name()
  -> string
```

Returns the object's class name.

## get_log


```lua
(method) praxis.lang.Object:get_log()
  -> praxis.log.Log
```

Returns the object's logger, creating it on first use.

## host


```lua
string?
```

## path


```lua
string?
```

## port


```lua
integer?
```

## query


```lua
string?
```

## query_values


```lua
(method) praxis.net.Uri:query_values()
  -> table<string, string[]>
```

Returns the query parsed into decoded names mapped to one-based value lists.

Repeated names collect every value in order. Returns an empty table when the
URI has no query.

## scheme


```lua
string?
```

## to_string


```lua
(method) praxis.lang.Object:to_string(depth?: integer)
  -> string
```

Returns the object formatted as `ClassName@address{fields}`.

@*param* `depth` — field recursion depth, defaults to 1

## to_table


```lua
(method) praxis.lang.Object:to_table(depth?: integer)
  -> table
```

Returns a plain table of the object's fields, dropping private fields,
metatables, and functions.

@*param* `depth` — recursion depth; unbounded when omitted