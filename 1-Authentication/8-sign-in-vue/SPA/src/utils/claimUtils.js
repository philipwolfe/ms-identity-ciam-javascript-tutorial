/*
 * Copyright (c) Microsoft Corporation. All rights reserved.
 * Licensed under the MIT License.
 */

export const createClaimsTable = (claims) => {
    const claimsTable = {};
    if (claims) {
        Object.keys(claims).forEach(key => {
            const claimItem = claims[key];
            const claimDescription = getClaimDescription(key);
            claimsTable[key] = [key, JSON.stringify(claimItem), claimDescription];
        });
    }
    return claimsTable;
};

/**
 * Maps claim keys to descriptions for common identity claims
 */
const getClaimDescription = (claimKey) => {
    const claimDescriptions = {
        'aud': 'Audience - identifies the intended recipient of the JWT',
        'iss': 'Issuer - identifies the principal that issued the JWT',
        'iat': 'Issued At - time at which the JWT was issued',
        'nbf': 'Not Before - time before which the JWT MUST NOT be accepted',
        'exp': 'Expiration Time - expiration time on or after which the JWT MUST NOT be accepted',
        'aio': 'Azure Information Only - internal Azure AD claim',
        'email': 'Email - primary email address of the user',
        'name': 'Name - full name of the user',
        'oid': 'Object ID - immutable identifier for the user in the directory',
        'sub': 'Subject - the principal about which the JWT is making a statement',
        'tid': 'Tenant ID - immutable identifier of the tenant',
        'unique_name': 'Unique Name - provides a human readable value that identifies the subject of the token',
        'upn': 'User Principal Name - username of the user',
        'uti': 'Unique Token Identifier - a claim useful for token revocation',
        'ver': 'Version - version of the ID token',
    };

    return claimDescriptions[claimKey] || 'Not available';
};
