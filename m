Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798453642;
	b=Oa1uPqW7moWNLJVWUXHnNHXKR7p3BzdzomSthnf3SY5aDOZxBCRVea+NsonV74YuJa4V
	 RqUB0VDTM8fiJBAg7egFKutbK+ZdCa1pGYzSnXLJnWfq2e9N7cxkDmb8zPMFCTK6/Scb/
	 agazzzf5Hwa/00t6zOcETuXEdTAB22pJE81+PwY1pdg0leiSGS3hmTAsKArj+7ERXoN/X
	 IxiN65mB7P3zGPCzoQKGJDiepJlERt1aPejDS3aK4KugHkDG+BMm90i5fdD9YIFS8mzA9
	 Ihy3yKoJ1F8OT3qfW2gFYy4gWWX6KFeb/ZiuqSvmV/tjUwoBjEzFObFsKgpaFXPh0nQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453642;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:MIME-Version:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=C5YcY2Ul6YBXGEh36XCAz4S4EFRstGOUDHJS2ouIRyk=;
	b=jNvmmSFeswA/1FOZciCD5XARVICBJ44nqnFkwD2d+ZwMSYh4QN57udUVHvn7jw8Z+rBd
	 GLQqjGa20P2Fg2Pp6ILOwsueN0UcihlhpySc9vKyucJyvpLRyldqF6OC/TpxUULHNQATI
	 7BbQJvnI3mkdhItZpwyEUIwrt9KMDjafDTYViT15fAwa+o0A62xjruVU4TURt3hfykzVP
	 eoS4UsvDC/dEujeHK5SZA6z8XVukeevdftChei27IdSElY+m085scXn5QrU5mENbi+a32
	 uIwCiX7EbyUvopHRA5RLwjoaE3IDz57fwr0+hn9Xv/JekgzmITmC0fm29l4WDmgXeQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=gu+xxNQn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.63
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013063.outbound.protection.outlook.com [40.107.162.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50EF2606A31F;
	Mon, 28 Dec 2026 10:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50EF2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=gu+xxNQn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lHjcAfDWALTfKiqzzZHHA3JBAS7gI7wWy0aOWvUp1pyTGSxeRk7P2C6Lrp/cMJhr7ELTAuQ8XvbqBRHQSgKha/9zhpFRrZhiL9FO+tS6aODfDDPJ9dAHUdxbJj8o8Cza3BRauv3ChTSMkA7JLqwv4x3tW3Z5DsnXLuyyPc3xvLoiblyviCHkq+dPT0TcWjetZ/k53MISALFL1LGkwidgww7pkaCEDElgqFT9sO45/4fmxIrYfzqqX3OAX7FAt3PLn8TA1/mnzPNq/BX5s6mumMpYhS4Cap/lyLFuSsyzcWJDcLP3FrsftoofLuffD+bv54XOO1FyPUfUidkJ0EIilA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C5YcY2Ul6YBXGEh36XCAz4S4EFRstGOUDHJS2ouIRyk=;
 b=HRaFjQAfuOfPUPDzU5yEive29cJ2/Oee6R1fz0hgtm2ysql2T676e7Xt5bVkm/3/smYLvDw+LLVSw2R8OUK/GK5XO006gAdDQrMJJe8e7BX5JTmZbMW/oFMKWOBcWnENCu4w8Aa+KKq+lc4JP94jAVFFF1dKZKMFL1hfMLHCaGyQ3IIjqHnfJSdUHFjQLlacXVGhAdRX69ZvUC7ATWxNpbAjef3F04z7k/4fAwak4ZKZM/yQR2DqEB9N/+b87OlKLny2Ar0yAKLhwLcE611weUuoY4MpIhMKtj/tSaYnJfKJkwCZkDJZ+d6QwS/gZW+443L3wRunSX3wpLb/yx/s7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C5YcY2Ul6YBXGEh36XCAz4S4EFRstGOUDHJS2ouIRyk=;
 b=gu+xxNQnNjhta0JmHIdvWDAytQ2j+/Pts456lMxcjE7oeykxg5SwzqwUyvjV8BlQ3pB4bhkRjeQrVJEeTsOocuZiG/jY7UI3bR7r+DvvhhVTugO3IdW9ep0CWb+DtKe4F/kgOlgV+mdeTg8oZvBqog/vB6Fjw/3MzUj1joBZjzw=
Received: from AS4PR02MB8766.eurprd02.prod.outlook.com (2603:10a6:20b:58e::17)
 by DB5PR02MB11890.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 10:27:18 +0000
Received: from AS4PR02MB8766.eurprd02.prod.outlook.com
 ([fe80::17a0:c606:109c:7dc5]) by AS4PR02MB8766.eurprd02.prod.outlook.com
 ([fe80::17a0:c606:109c:7dc5%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 10:27:18 +0000
From: Kanak Shilledar <Kanak.Shilledar@axis.com>
To: "krzk@kernel.org" <krzk@kernel.org>, "linux@roeck-us.net"
	<linux@roeck-us.net>, "wim@linux-watchdog.org" <wim@linux-watchdog.org>,
	"robh@kernel.org" <robh@kernel.org>, "krzk+dt@kernel.org"
	<krzk+dt@kernel.org>, "peter.griffin@linaro.org" <peter.griffin@linaro.org>,
	Jesper Nilsson <Jesper.Nilsson@axis.com>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, Lars Persson <Lars.Persson@axis.com>,
	"alim.akhtar@samsung.com" <alim.akhtar@samsung.com>
CC: "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, linux-arm-kernel
	<linux-arm-kernel@axis.com>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-samsung-soc@vger.kernel.org"
	<linux-samsung-soc@vger.kernel.org>, "linux-watchdog@vger.kernel.org"
	<linux-watchdog@vger.kernel.org>
Subject: Re: [PATCH internal-v2 1/3] dt-bindings: watchdog: samsung-wdt: Add
 compatible for ARTPEC-8
Thread-Topic: [PATCH internal-v2 1/3] dt-bindings: watchdog: samsung-wdt: Add
 compatible for ARTPEC-8
Thread-Index: AQHdlrEJHjG+rRqe50utd9Hxmu3S5rdyN82AgAAG1IA=
Date: Mon, 28 Dec 2026 10:27:18 +0000
Message-ID: <4e7948eacfea796523f95b4b5028a4ec13a879ff.camel@axis.com>
References: <20261228-artpec8-wdt-update-v1-0-35cb63fb00dd@axis.com>
	 <20261228-artpec8-wdt-update-v1-1-35cb63fb00dd@axis.com>
	 <6acaa442-3d3a-44ca-a199-08b4592f82c7@kernel.org>
In-Reply-To: <6acaa442-3d3a-44ca-a199-08b4592f82c7@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
x-ms-traffictypediagnostic: AS4PR02MB8766:EE_|DB5PR02MB11890:EE_
x-ms-publictraffictype: Email
client-request-id: 321dc0bc-7dc6-4ee7-bc62-dbe1c36efe85
request-id: 618a2013-de4a-42e6-3b49-08df64cd2683
x-ms-office365-filtering-correlation-id: 618a2013-de4a-42e6-3b49-08df64cd2683
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|23010399003|261223233116899003|366016|1800799024|6049299003|22082099003|18002099003|921020|38070700021|10067099003|261026121527099003|11063799006|4143699003|56012099006|4053099003;
x-microsoft-antispam-message-info:
 3jeg7PVmnLz8ob+oajBAx7gDaF8Doepsws3jP6TtocCWxQLgXZP07OvsRTzEwlIXINQ1gjAV4DEndNZrCu8iM+VopO6IEEN6OrGIRnRiATuiS+vhDbvBo8ruLpBnFJleNncbZ1uutQX60+JtSXTMmfT9/E5lgYLqbM9QNvQHjmDzFvVDaEny9KkprS3uOP94dGFCashAkB5V0jNHeHvPfYGI09/+G3vhATDM91TTDHUHuh277y5PcR4PRMlsOxnPCCL0BLW3NJzHIEt3CO1tS1RVy4cvwCCH5WUGwAowmRAjSjf9IdCyGW5w2vfXm7C0NTrvZD2K0V2EvZeTgmmfSDQjsRlxN6alkYJRxj2P49ylxIaBNBBwskifjRvzPCJlUkZIeO6HasPCC2xHOqgIq7Su9oKWDBPgqcdeC53X2vOo3KsEfCYwbeXAOcl38qF9R0/4LGmLRvDH7a75KPJ01wtELzA4EHvCml7+56OqfDZeUcfIppQZDzvbmQ7XYI0yi8jgJb6QhEra8dl3/3FLmz4vQqy2jXHXNWyneAt0Y40T+8YqoNANzWjACNDEt3ODOXBNHdncsHZM1PERvPmXK+L75FhOtMsIWgHo5q5im69NZbRn5nPrVaxqPiweSst02BOa0rH5Z2g1+3iLbQo2lUR280wQ2LUWtMF2ttX9deqHsPJidakMLvptox33ELM71GUAUB394wdna8xsaUTBuXpytBIRvWFxjLMYmFummEqBKDC/oK5a1whGuV9PLrGN
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(261223233116899003)(366016)(1800799024)(6049299003)(22082099003)(18002099003)(921020)(38070700021)(10067099003)(261026121527099003)(11063799006)(4143699003)(56012099006)(4053099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?c212emN5ZUlVM25CQ3ZoWWRFRFQ5Z3ZIRUxBcklBRGFkUnpEWnVFM0RCNEky?=
 =?utf-8?B?T0EwRGRTbmNUeFRvZGNwRTlZci9iRFNFczhCWjJobzFyTzA1dnNWdUhMbng4?=
 =?utf-8?B?Vlh4Vkl2cDQvb2YzeitLYnc0NjdBRFIrNThtNVE1VW5uVXJ5Q0xPVmNDa2Ns?=
 =?utf-8?B?TUtqZDZKa3h6T3Y3Y0NWMkx2T29RVy9ML3hPYm5RMDBROVhjSWl3NEovcWY2?=
 =?utf-8?B?YXNBWmFjcVkvMEtmakpQbUIrMkRNblVDcWhSaFd6TkdqeHZ6dGZhYVFFVzdF?=
 =?utf-8?B?cjZwQzhRNXdLSUtxMTZ2NXhRSy9Kd2FxYzJrSlZWK0xybXNBaGVMOHQ4cE9z?=
 =?utf-8?B?YUM1VnBJZ3RsaWIzM1RkWkNuQm9vMzlqQnVIK1ZpTWt6K2VoeEZVaVhZeHpT?=
 =?utf-8?B?WDVLS2ppSkxIUmRVSjFPaHdxd0VwbjJaOXBNKyt3ckcrQ1cvS0JabEFva0tx?=
 =?utf-8?B?MWFYQVVuRkZjckh1WThhM3gvSUtpd2ZtSVU3UTBSbXB4b2gyQ05uK2xwdzBz?=
 =?utf-8?B?SWY0d3FCUU8xU2M4SlZwVXA5cjBUcXMxeGtiL1FGckhVaXpaN3ZvRFJ5MzVH?=
 =?utf-8?B?S0xsdUpiUGExeDR5TnBuTXpZcVdXNFU4M2k2SEtZdkx0OVp1Mmwza3dOWHlG?=
 =?utf-8?B?QWFTU0Z2ZE1pUnd1cS9vd0JMWit0WnI2SEJEWUhLU20zMU9UWUR4NXZrOTZK?=
 =?utf-8?B?YWRxVGpmSk9ia1NWRWhlZ1h2UTQ4RUNJVTVmbTkvRmxFcUlSN1NBVmxtVkxy?=
 =?utf-8?B?ZTdrZW0xT05lTnVDVUdMdUZ1aEpiWWxxQ2VaZWFPajlzbFJKMVppU2RHVkVh?=
 =?utf-8?B?clJpOVYxSytUTlpBeDJTdTRXYlVtR0RuSW04elVxa2xlakh0VGpKSGdTdUFF?=
 =?utf-8?B?Kzd1cDJ1NzlPOEY2YWFpbUVVd0Rpak92MU5LanRVWXU3eDBXWlhMWTQzaUR6?=
 =?utf-8?B?Q3c3cWpYT0l0Z1RFZ25kU1Y3TlN5bzRTcDBlUmVuaUdzbkNUejQ4ZzZNT2Rj?=
 =?utf-8?B?TTFLaU9xRmVuVVVXblpWdVYzVXRsTW1nVHl2bjc5OFhkRFY3bGhxVHU0emlh?=
 =?utf-8?B?N2NHOUpxekNBR1pvb2Nia3ArVmxZbmQyaGJXcmE0T0lmSnlDMEpVRUZqTUNZ?=
 =?utf-8?B?RC9TWEJYUEFTUUdSRlNGYUJQWGpxWVRZaURLUWlMNkduNWI4Zm9sTHFQMExy?=
 =?utf-8?B?VGkwU0U2M2JCNzRiZ2c5SXZ4SXRJWURHeWNDdElDeDVuUW43aTFhUzVlQ0s4?=
 =?utf-8?B?Skx5cEpEbEhLVWVFd0pveS9ST1lyNVpVSG9JcHFub1RYUTVFbEJJWVdVNDA4?=
 =?utf-8?B?c1ZEb1ZjbDlSUWY3b3lseWlTS045eFdvQTR6RTJ3ME1Tb2MwWGRlYW15M1V6?=
 =?utf-8?B?M0hCR0NtcE84cGZ4QTJBbWxkUHc3YWpXbmw1TEk0V01GNy9OOTBxZS9QYW85?=
 =?utf-8?B?SXl5YkViOW1acGU1Y05idTA5ZW5rdGZPNmswR1ZGSXRyVHBwVWNHVnBWSTZZ?=
 =?utf-8?B?QXgwVzkrWFA4VHBTT25PRkk0S0k1VjdVdnUrMEx4NXNPTzhEaHVqbUNLWEht?=
 =?utf-8?B?TExFVmNBVGJsUmVEY3d4R21xYUs1V2U2b3BVd2pKVTdLSEVPVnc0Ny9uSzNW?=
 =?utf-8?B?bXJzM3VNSFZubHBIdnlmVzJXblQ4TWVLSzlLNFdxRE04bEU4VTdybFhkMEZT?=
 =?utf-8?B?T1pCWEtwbFRNS2xYY0VtWmd5Q2prS3pXQ1ZNYzBSVHlESGcwcmJSTHNhQkUr?=
 =?utf-8?B?ZFE5L1FQQUMwN1JFTEFpZ1M5ZWEraUdRM3ZyYXVKNlF3WnFPaEJEcUg5amYr?=
 =?utf-8?B?OWVOSjNCRTdkMkNLR01UKzIzV0xMenJlWVMrN2dJdERMbUZWQmRLVDltVE9k?=
 =?utf-8?B?bDlvZXNMWVlBeFB2YjBHV1FXWkFuRmx0dUpDK2Z2T05CNlp0L3ZlWVhRSnVC?=
 =?utf-8?B?OWxpTWN5R0l1eVl1SkptT05aVCtFQzlHRDhabzV5NmFFS0ljZW9nbWI2ekxY?=
 =?utf-8?B?bGpjNG1jaTFMaHFpQ2duNDZ1Qmt4bks3ZlZXOTRHbkFrSVFSbUhMNUR2bnhn?=
 =?utf-8?B?aCtZaTJlWUVoWk9adXo1Z2VZVVp1UnNyMFhDaU5BYjh6QmNCNUNsaytvR2k1?=
 =?utf-8?B?K3N6aThWcUZCSXpoSWtSVjVOb2M3NTJaVkM3V2hrZ1FIV3NsWkVDK3Y0Znd4?=
 =?utf-8?B?RlVCT24zOFEySzFiYmNSbnc5VmRTVFNRUUhhVEsxRVNOdTJha2hxcHRmYVQv?=
 =?utf-8?B?MEwvZTFZMnB4TUxKaTFBNTRUUGtrb1NvVmp5RGhYL1M1WU8yMXF5OHhnaFo3?=
 =?utf-8?B?ZHBCYk9mR1J6eU5xUDNXUjNjMU9PQzE1WlllUk5qQ0lUNFllZmZWdz09?=
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="=-7ASQ5Pw5mcBmHmtoxju5"
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS4PR02MB8766.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 618a2013-de4a-42e6-3b49-08df64cd2683
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 10:27:18.7072
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zMsyT118byujwIct7bDS7Qg6i5LGroRPcqyglLOe5o1wEuz1SieztfhuOQM0YjlT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB5PR02MB11890

--=-7ASQ5Pw5mcBmHmtoxju5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,
Sorry for the incorrect subject, I will fix the subject and send it.

Thanks and Regards,
Kanak Shilledar

On Mon, 2026-12-28 at 11:02 +0100, Krzysztof Kozlowski wrote:
> On 28/12/2026 10:51, Kanak Shilledar wrote:
> > Axis ARTPEC-8 uses the samsung watchdog. Document the specific
> > `axis,artpec8-wdt` compatible in samsung-wdt binding.
> >=20
> > Signed-off-by: Kanak Shilledar <kanak.shilledar@axis.com>
> > ---
>=20
> Please do not send us internal patches.
>=20
> Best regards,
> Krzysztof


--=-7ASQ5Pw5mcBmHmtoxju5
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iJEEABYKADkWIQTOMrdbv2P+LZwbQtLEY9j7t8KaZwUCazI5gxsUgAAAAAAEAA5t
YW51MiwyLjUrMS4xMiwyLDIACgkQxGPY+7fCmmew8QD+OG5DbyZsPRisDqWvxOpi
phvmxhbOS7+4zitFymnCXbYA/AuqWiiWpiXbvFZcIDy0ZBPBmV3Ci2Cyfi7yaXEw
YDsA
=ZA0R
-----END PGP SIGNATURE-----

--=-7ASQ5Pw5mcBmHmtoxju5--
