# PyTM: HelpDesk

Умовний сервіс технічної підтримки: користувач подає заявку через веб-API, сервер працює зі сховищем заявок. Слабкі місця задані як припущення для аналізу.

## Потоки

| Потік | Джерело | Призначення | Протокол | Порт |
|---|---|---|---|---|
|Submit or read ticket|Support portal user|HelpDesk API|HTTP|80|
|Read or write ticket records|HelpDesk API|Ticket storage|TCP|5432|


## Потенційні загрози


### INP03 — Server Side Include (SSI) Injection

- Об'єкт: HelpDesk API
- Серйозність PyTM: High
- Заходи: Set the OPTIONS IncludesNOEXEC in the global access.conf file or local .htaccess (Apache) file to deny SSI execution in directories that do not need them. All user controllable input must be appropriately sanitized before use in the application. This includes omitting, or encoding, certain characters or strings that have the potential of being interpreted as part of an SSI directive. Server Side Includes must be enabled only if there is a strong business reason to do so. Every additional component enabled on the web server increases the attack surface as well as administrative overhead.


### INP04 — HTTP Request Splitting

- Об'єкт: HelpDesk API
- Серйозність PyTM: High
- Заходи: Make sure to install the latest vendor security patches available for the web server. If possible, make use of SSL. Install a web application firewall that has been secured against HTTP Request Splitting. Use web servers that employ a tight HTTP parsing process.


### INP05 — Command Line Execution through SQL Injection

- Об'єкт: HelpDesk API
- Серйозність PyTM: Very High
- Заходи: Disable MSSQL xp_cmdshell directive on the databaseProperly validate the data (syntactically and semantically) before writing it to the database. Do not implicitly trust the data stored in the database. Re-validate it prior to usage to make sure that it is safe to use in a given context (e.g. as a command line argument).


### AA01 — Authentication Abuse/ByPass

- Об'єкт: HelpDesk API
- Серйозність PyTM: Medium
- Заходи: Use strong authentication and authorization mechanisms. A proven protocol is OAuth 2.0, which enables a third-party application to obtain limited access to an API.


### DS01 — Excavation

- Об'єкт: HelpDesk API
- Серйозність PyTM: Medium
- Заходи: Minimize error/response output to only what is necessary for functional use or corrective language. Remove potentially sensitive information that is not necessary for the application&#x27;s functionality.


### DE02 — Double Encoding

- Об'єкт: HelpDesk API
- Серйозність PyTM: Medium
- Заходи: Assume all input is malicious. Create a white list that defines all valid input to the software system based on the requirements specifications. Input that does not match against the white list should not be permitted to enter into the system. Test your decoding process against malicious input. Be aware of the threat of alternative method of data encoding and obfuscation technique such as IP address encoding. When client input is required from web-based forms, avoid using the GET method to submit data, as the method causes the form data to be appended to the URL and is easily manipulated. Instead, use the POST method whenever possible. Any security checks should occur after the data has been decoded and validated as correct data format. Do not repeat decoding process, if bad character are left after decoding process, treat the data as suspicious, and fail the validation process.Refer to the RFCs to safely decode URL. Regular expression can be used to match safe URL patterns. However, that may discard valid URL requests if the regular expression is too restrictive. There are tools to scan HTTP requests to the server for valid URL such as URLScan from Microsoft (http://www.microsoft.com/technet/security/tools/urlscan.mspx).


### AC01 — Privilege Abuse

- Об'єкт: HelpDesk API
- Серйозність PyTM: Medium
- Заходи: Use strong authentication and authorization mechanisms. A proven protocol is OAuth 2.0, which enables a third-party application to obtain limited access to an API.


### DO01 — Flooding

- Об'єкт: HelpDesk API
- Серйозність PyTM: Medium
- Заходи: Ensure that protocols have specific limits of scale configured. Specify expectations for capabilities and dictate which behaviors are acceptable when resource allocation reaches limits. Uniformly throttle all requests in order to make it more difficult to consume resources more quickly than they can again be freed.


### HA01 — Path Traversal

- Об'єкт: HelpDesk API
- Серйозність PyTM: Very High
- Заходи: Design: Configure the access control correctly. Design: Enforce principle of least privilege. Design: Execute programs with constrained privileges, so parent process does not open up further vulnerabilities. Ensure that all directories, temporary directories and files, and memory are executing with limited privileges to protect against remote execution. Design: Input validation. Assume that user inputs are malicious. Utilize strict type, character, and encoding enforcement. Design: Proxy communication to host, so that communications are terminated at the proxy, sanitizing the requests before forwarding to server host. 6. Design: Run server interfaces with a non-root account and/or utilize chroot jails or other configuration techniques to constrain privileges even if attacker gains some limited access to commands. Implementation: Host integrity monitoring for critical files, directories, and processes. The goal of host integrity monitoring is to be aware when a security issue has occurred so that incident response and other forensic activities can begin. Implementation: Perform input validation for all remote content, including remote and user-generated content. Implementation: Perform testing such as pen-testing and vulnerability scanning to identify directories, programs, and interfaces that grant direct access to executables. Implementation: Use indirect references rather than actual file names. Implementation: Use possible permissions on file access when developing and deploying web applications. Implementation: Validate user input by only accepting known good. Ensure all content that is delivered to client is sanitized against an acceptable content specification -- whitelisting approach.


### DO02 — Excessive Allocation

- Об'єкт: HelpDesk API
- Серйозність PyTM: Medium
- Заходи: Limit the amount of resources that are accessible to unprivileged users. Assume all input is malicious. Consider all potentially relevant properties when validating input. Consider uniformly throttling all requests in order to make it more difficult to consume resources more quickly than they can again be freed. Use resource-limiting settings, if possible.


### INP08 — Format String Injection

- Об'єкт: HelpDesk API
- Серйозність PyTM: High
- Заходи: Limit the usage of formatting string functions. Strong input validation - All user-controllable input must be validated and filtered for illegal formatting characters.


### INP09 — LDAP Injection

- Об'єкт: HelpDesk API
- Серйозність PyTM: High
- Заходи: Strong input validation - All user-controllable input must be validated and filtered for illegal characters as well as LDAP content. Use of custom error pages - Attackers can glean information about the nature of queries from descriptive error messages. Input validation must be coupled with customized error pages that inform about an error without disclosing information about the LDAP or application.


### INP10 — Parameter Injection

- Об'єкт: HelpDesk API
- Серйозність PyTM: Medium
- Заходи: Implement an audit log written to a separate host. In the event of a compromise, the audit log may be able to provide evidence and details of the compromise. Treat all user input as untrusted data that must be validated before use.


### INP11 — Relative Path Traversal

- Об'єкт: HelpDesk API
- Серйозність PyTM: High
- Заходи: Design: Input validation. Assume that user inputs are malicious. Utilize strict type, character, and encoding enforcement. Implementation: Perform input validation for all remote content, including remote and user-generated content. Implementation: Validate user input by only accepting known good. Ensure all content that is delivered to client is sanitized against an acceptable content specification -- whitelisting approach. Implementation: Prefer working without user input when using file system calls. Implementation: Use indirect references rather than actual file names. Implementation: Use possible permissions on file access when developing and deploying web applications.


### INP14 — Input Data Manipulation

- Об'єкт: HelpDesk API
- Серйозність PyTM: Medium
- Заходи: Validation of user input for type, length, data-range, format, etc.


### CR03 — Dictionary-based Password Attack

- Об'єкт: HelpDesk API
- Серйозність PyTM: High
- Заходи: Create a strong password policy and ensure that your system enforces this policy.Implement an intelligent password throttling mechanism. Care must be taken to assure that these mechanisms do not excessively enable account lockout attacks such as CAPEC-02.


### DS03 — Footprinting

- Об'єкт: HelpDesk API
- Серйозність PyTM: Very Low
- Заходи: Keep patches up to date by installing weekly or daily if possible.Shut down unnecessary services/ports.Change default passwords by choosing strong passwords.Curtail unexpected input.Encrypt and password-protect sensitive data.Avoid including information that has the potential to identify and compromise your organization&#x27;s security such as access to business plans, formulas, and proprietary documents.


### AC06 — Using Malicious Files

- Об'єкт: HelpDesk API
- Серйозність PyTM: Very High
- Заходи: Design: Enforce principle of least privilegeDesign: Run server interfaces with a non-root account and/or utilize chroot jails or other configuration techniques to constrain privileges even if attacker gains some limited access to commands.Implementation: Perform testing such as pen-testing and vulnerability scanning to identify directories, programs, and interfaces that grant direct access to executables.


### HA03 — Web Application Fingerprinting

- Об'єкт: HelpDesk API
- Серйозність PyTM: Low
- Заходи: Implementation: Obfuscate server fields of HTTP response.Implementation: Hide inner ordering of HTTP response header.Implementation: Customizing HTTP error codes such as 404 or 500.Implementation: Hide URL file extension.Implementation: Hide HTTP response header software information filed.Implementation: Hide cookie&#x27;s software information filed.Implementation: Appropriately deal with error messages.Implementation: Obfuscate database type in Database API&#x27;s error message.


### SC02 — XSS Targeting Non-Script Elements

- Об'єкт: HelpDesk API
- Серйозність PyTM: Very High
- Заходи: In addition to the traditional input fields, all other user controllable inputs, such as image tags within messages or the likes, must also be subjected to input validation. Such validation should ensure that content that can be potentially interpreted as script by the browser is appropriately filtered.All output displayed to clients must be properly escaped. Escaping ensures that the browser interprets special scripting characters literally and not as script to be executed.


### AC07 — Exploiting Incorrectly Configured Access Control Security Levels

- Об'єкт: HelpDesk API
- Серйозність PyTM: Medium
- Заходи: Design: Configure the access control correctly.


### SC03 — Embedding Scripts within Scripts

- Об'єкт: HelpDesk API
- Серйозність PyTM: High
- Заходи: Use browser technologies that do not allow client side scripting.Utilize strict type, character, and encoding enforcement.Server side developers should not proxy content via XHR or other means. If a HTTP proxy for remote content is setup on the server side, the client&#x27;s browser has no way of discerning where the data is originating from.Ensure all content that is delivered to client is sanitized against an acceptable content specification.Perform input validation for all remote content.Perform output validation for all remote content.Disable scripting languages such as JavaScript in browserSession tokens for specific hostPatching software. There are many attack vectors for XSS on the client side and the server side. Many vulnerabilities are fixed in service packs for browser, web servers, and plug in technologies, staying current on patch release that deal with XSS countermeasures mitigates this.Privileges are constrained, if a script is loaded, ensure system runs in chroot jail or other limited authority mode


### INP16 — PHP Remote File Inclusion

- Об'єкт: HelpDesk API
- Серйозність PyTM: High
- Заходи: Implementation: Perform input validation for all remote content, including remote and user-generated contentImplementation: Only allow known files to be included (whitelist)Implementation: Make use of indirect references passed in URL parameters instead of file namesConfiguration: Ensure that remote scripts cannot be include in the include or require PHP directives


### AA02 — Principal Spoof

- Об'єкт: HelpDesk API
- Серйозність PyTM: Medium
- Заходи: Employ robust authentication processes (e.g., multi-factor authentication).


### DS04 — XSS Targeting Error Pages

- Об'єкт: HelpDesk API
- Серйозність PyTM: Medium
- Заходи: Design: Use libraries and templates that minimize unfiltered input.Implementation: Normalize, filter and white list any input that will be used in error messages.Implementation: The victim should configure the browser to minimize active content from untrusted sources.


### SC04 — XSS Using Alternate Syntax

- Об'єкт: HelpDesk API
- Серйозність PyTM: High
- Заходи: Design: Use browser technologies that do not allow client side scripting.Design: Utilize strict type, character, and encoding enforcementImplementation: Ensure all content that is delivered to client is sanitized against an acceptable content specification.Implementation: Ensure all content coming from the client is using the same encoding; if not, the server-side application must canonicalize the data before applying any filtering.Implementation: Perform input validation for all remote content, including remote and user-generated contentImplementation: Perform output validation for all remote content.Implementation: Disable scripting languages such as JavaScript in browserImplementation: Patching software. There are many attack vectors for XSS on the client side and the server side. Many vulnerabilities are fixed in service packs for browser, web servers, and plug in technologies, staying current on patch release that deal with XSS countermeasures mitigates this.


### CR05 — Encryption Brute Forcing

- Об'єкт: HelpDesk API
- Серйозність PyTM: Low
- Заходи: Use commonly accepted algorithms and recommended key sizes. The key size used will depend on how important it is to keep the data confidential and for how long.In theory a brute force attack performing an exhaustive key space search will always succeed, so the goal is to have computational security. Moore&#x27;s law needs to be taken into account that suggests that computing resources double every eighteen months.


### AC08 — Manipulate Registry Information

- Об'єкт: HelpDesk API
- Серйозність PyTM: Medium
- Заходи: Ensure proper permissions are set for Registry hives to prevent users from modifying keys.Employ a robust and layered defensive posture in order to prevent unauthorized users on your system.Employ robust identification and audit/blocking via whitelisting of applications on your system. Unnecessary applications, utilities, and configurations will have a presence in the system registry that can be leveraged by an adversary through this attack pattern.


### SC05 — Removing Important Client Functionality

- Об'єкт: HelpDesk API
- Серйозність PyTM: High
- Заходи: Design: For any security checks that are performed on the client side, ensure that these checks are duplicated on the server side.Design: Ship client-side application with integrity checks (code signing) when possible.Design: Use obfuscation and other techniques to prevent reverse engineering the client code.


### INP17 — XSS Using MIME Type Mismatch

- Об'єкт: HelpDesk API
- Серйозність PyTM: Medium
- Заходи: Design: Browsers must invoke script filters to detect that the specified MIME type of the file matches the actual type of its content before deciding which script interpreter to use.


### AA03 — Exploitation of Trusted Credentials

- Об'єкт: HelpDesk API
- Серйозність PyTM: High
- Заходи: Design: utilize strong federated identity such as SAML to encrypt and sign identity tokens in transit.Implementation: Use industry standards session key generation mechanisms that utilize high amount of entropy to generate the session key. Many standard web and application servers will perform this task on your behalf.Implementation: If the session identifier is used for authentication, such as in the so-called single sign on use cases, then ensure that it is protected at the same level of assurance as authentication tokens.Implementation: If the web or application server supports it, then encrypting and/or signing the session ID (such as cookie) can protect the ID if intercepted.Design: Use strong session identifiers that are protected in transit and at rest.Implementation: Utilize a session timeout for all sessions, for example 20 minutes. If the user does not explicitly logout, the server terminates their session after this period of inactivity. If the user logs back in then a new session key is generated.Implementation: Verify of authenticity of all session IDs at runtime.


### AC09 — Functionality Misuse

- Об'єкт: HelpDesk API
- Серйозність PyTM: Medium
- Заходи: Perform comprehensive threat modeling, a process of identifying, evaluating, and mitigating potential threats to the application. This effort can help reveal potentially obscure application functionality that can be manipulated for malicious purposes.When implementing security features, consider how they can be misused and compromised.


### INP18 — Fuzzing and observing application log data/errors for application mapping

- Об'єкт: HelpDesk API
- Серйозність PyTM: Low
- Заходи: Design: Construct a &#x27;code book&#x27; for error messages. When using a code book, application error messages aren&#x27;t generated in string or stack trace form, but are catalogued and replaced with a unique (often integer-based) value &#x27;coding&#x27; for the error. Such a technique will require helpdesk and hosting personnel to use a &#x27;code book&#x27; or similar mapping to decode application errors/logs in order to respond to them normally.Design: wrap application functionality (preferably through the underlying framework) in an output encoding scheme that obscures or cleanses error messages to prevent such attacks. Such a technique is often used in conjunction with the above &#x27;code book&#x27; suggestion.Implementation: Obfuscate server fields of HTTP response.Implementation: Hide inner ordering of HTTP response header.Implementation: Customizing HTTP error codes such as 404 or 500.Implementation: Hide HTTP response header software information filed.Implementation: Hide cookie&#x27;s software information filed.Implementation: Obfuscate database type in Database API&#x27;s error message.


### AA04 — Exploiting Trust in Client

- Об'єкт: HelpDesk API
- Серйозність PyTM: High
- Заходи: Design: Ensure that client process and/or message is authenticated so that anonymous communications and/or messages are not accepted by the system.Design: Do not rely on client validation or encoding for security purposes.Design: Utilize digital signatures to increase authentication assurance.Design: Utilize two factor authentication to increase authentication assurance.Implementation: Perform input validation for all remote content.


### INP19 — XML External Entities Blowup

- Об'єкт: HelpDesk API
- Серйозність PyTM: Medium
- Заходи: This attack may be mitigated by tweaking the XML parser to not resolve external entities. If external entities are needed, then implement a custom XmlResolver that has a request timeout, data retrieval limit, and restrict resources it can retrieve locally.


### AC11 — Session Credential Falsification through Manipulation

- Об'єкт: HelpDesk API
- Серйозність PyTM: Medium
- Заходи: Implementation: Use session IDs that are difficult to guess or brute-force: One way for the attackers to obtain valid session IDs is by brute-forcing or guessing them. By choosing session identifiers that are sufficiently random, brute-forcing or guessing becomes very difficult. Implementation: Regenerate and destroy session identifiers when there is a change in the level of privilege: This ensures that even though a potential victim may have followed a link with a fixated identifier, a new one is issued when the level of privilege changes.


### INP21 — DTD Injection

- Об'єкт: HelpDesk API
- Серйозність PyTM: Medium
- Заходи: Design: Sanitize incoming DTDs to prevent excessive expansion or other actions that could result in impacts like resource depletion.Implementation: Disallow the inclusion of DTDs as part of incoming messages.Implementation: Use XML parsing tools that protect against DTD attacks.


### INP22 — XML Attribute Blowup

- Об'єкт: HelpDesk API
- Серйозність PyTM: High
- Заходи: This attack may be mitigated completely by using a parser that is not using a vulnerable container. Mitigation may also limit the number of attributes per XML element.


### INP28 — XSS Targeting URI Placeholders

- Об'єкт: HelpDesk API
- Серйозність PyTM: High
- Заходи: Design: Use browser technologies that do not allow client side scripting.Design: Utilize strict type, character, and encoding enforcement.Implementation: Ensure all content that is delivered to client is sanitized against an acceptable content specification.Implementation: Ensure all content coming from the client is using the same encoding; if not, the server-side application must canonicalize the data before applying any filtering.Implementation: Perform input validation for all remote content, including remote and user-generated contentImplementation: Perform output validation for all remote content.Implementation: Disable scripting languages such as JavaScript in browserImplementation: Patching software. There are many attack vectors for XSS on the client side and the server side. Many vulnerabilities are fixed in service packs for browser, web servers, and plug in technologies, staying current on patch release that deal with XSS countermeasures mitigates this.


### INP29 — XSS Using Doubled Characters

- Об'єкт: HelpDesk API
- Серйозність PyTM: Medium
- Заходи: Design: Use libraries and templates that minimize unfiltered input.Implementation: Normalize, filter and sanitize all user supplied fields.Implementation: The victim should configure the browser to minimize active content from untrusted sources.


### INP34 — SOAP Array Overflow

- Об'єкт: HelpDesk API
- Серйозність PyTM: High
- Заходи: If the server either verifies the correctness of the stated array size or if the server stops processing an array once the stated number of elements have been read, regardless of the actual array size, then this attack will fail. The former detects the malformed SOAP message while the latter ensures that the server does not attempt to load more data than was allocated for.


### INP36 — HTTP Response Smuggling

- Об'єкт: HelpDesk API
- Серйозність PyTM: Medium
- Заходи: Design: Employ strict adherence to interpretations of HTTP messages wherever possible.Implementation: Encode header information provided by user input so that user-supplied content is not interpreted by intermediaries.


### INP37 — HTTP Request Smuggling

- Об'єкт: HelpDesk API
- Серйозність PyTM: High
- Заходи: HTTP Request Smuggling is usually targeted at web servers. Therefore, in such cases, careful analysis of the entities must occur during system design prior to deployment. If there are known differences in the way the entities parse HTTP requests, the choice of entities needs consideration.Employing an application firewall can help. However, there are instances of the firewalls being susceptible to HTTP Request Smuggling as well.


### AC16 — Session Credential Falsification through Prediction

- Об'єкт: HelpDesk API
- Серйозність PyTM: High
- Заходи: Use a strong source of randomness to generate a session ID.Use adequate length session IDs. Do not use information available to the user in order to generate session ID (e.g., time).Ideas for creating random numbers are offered by Eastlake [RFC1750]. Encrypt the session ID if you expose it to the user. For instance session ID can be stored in a cookie in encrypted format.


### AC17 — Session Hijacking - ServerSide

- Об'єкт: HelpDesk API
- Серйозність PyTM: Very High
- Заходи: Properly encrypt and sign identity tokens in transit, and use industry standard session key generation mechanisms that utilize high amount of entropy to generate the session key. Many standard web and application servers will perform this task on your behalf. Utilize a session timeout for all sessions. If the user does not explicitly logout, terminate their session after this period of inactivity. If the user logs back in then a new session key should be generated.


### AC01 — Privilege Abuse

- Об'єкт: Ticket storage
- Серйозність PyTM: Medium
- Заходи: Use strong authentication and authorization mechanisms. A proven protocol is OAuth 2.0, which enables a third-party application to obtain limited access to an API.


### DO02 — Excessive Allocation

- Об'єкт: Ticket storage
- Серйозність PyTM: Medium
- Заходи: Limit the amount of resources that are accessible to unprivileged users. Assume all input is malicious. Consider all potentially relevant properties when validating input. Consider uniformly throttling all requests in order to make it more difficult to consume resources more quickly than they can again be freed. Use resource-limiting settings, if possible.


### CR05 — Encryption Brute Forcing

- Об'єкт: Ticket storage
- Серйозність PyTM: Low
- Заходи: Use commonly accepted algorithms and recommended key sizes. The key size used will depend on how important it is to keep the data confidential and for how long.In theory a brute force attack performing an exhaustive key space search will always succeed, so the goal is to have computational security. Moore&#x27;s law needs to be taken into account that suggests that computing resources double every eighteen months.


### DE04 — Audit Log Manipulation

- Об'єкт: Ticket storage
- Серйозність PyTM: High
- Заходи: Use Principle of Least Privilege to avoid unauthorized access to log files leading to manipulation/injection on those files. Do not allow tainted data to be written in the log file without prior input validation. Whitelisting may be used to properly validate the data. Use synchronization to control the flow of execution. Use static analysis tool to identify log forging vulnerabilities. Avoid viewing logs with tools that may interpret control characters in the file, such as command-line shells.


### DE01 — Interception

- Об'єкт: Submit or read ticket
- Серйозність PyTM: Medium
- Заходи: Leverage encryption to encode the transmission of data thus making it accessible only to authorized parties.


### AC05 — Content Spoofing

- Об'єкт: Submit or read ticket
- Серйозність PyTM: Medium
- Заходи: Validation of user input for type, length, data-range, format, etc. Encoding any user input that will be output by the web application.


### DE03 — Sniffing Attacks

- Об'єкт: Submit or read ticket
- Серйозність PyTM: Medium
- Заходи: Encrypt sensitive information when transmitted on insecure mediums to prevent interception.


### CR06 — Communication Channel Manipulation

- Об'єкт: Submit or read ticket
- Серйозність PyTM: High
- Заходи: Encrypt all sensitive communications using properly-configured cryptography.Design the communication system such that it associates proper authentication/authorization with each channel/message.


### CR08 — Client-Server Protocol Manipulation

- Об'єкт: Submit or read ticket
- Серйозність PyTM: Medium
- Заходи: Use strong authentication protocols.


### DE01 — Interception

- Об'єкт: Read or write ticket records
- Серйозність PyTM: Medium
- Заходи: Leverage encryption to encode the transmission of data thus making it accessible only to authorized parties.


### AC05 — Content Spoofing

- Об'єкт: Read or write ticket records
- Серйозність PyTM: Medium
- Заходи: Validation of user input for type, length, data-range, format, etc. Encoding any user input that will be output by the web application.


### DE03 — Sniffing Attacks

- Об'єкт: Read or write ticket records
- Серйозність PyTM: Medium
- Заходи: Encrypt sensitive information when transmitted on insecure mediums to prevent interception.


### CR06 — Communication Channel Manipulation

- Об'єкт: Read or write ticket records
- Серйозність PyTM: High
- Заходи: Encrypt all sensitive communications using properly-configured cryptography.Design the communication system such that it associates proper authentication/authorization with each channel/message.


### CR08 — Client-Server Protocol Manipulation

- Об'єкт: Read or write ticket records
- Серйозність PyTM: Medium
- Заходи: Use strong authentication protocols.

||

