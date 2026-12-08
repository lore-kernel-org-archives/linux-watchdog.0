Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.126
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796735094;
	b=S5fLJdAV3afZeKLgTcsS13h6CPhONvHsU8pjHrszyPNeG01CLrPti1wgmdLWbyuqaEJ1
	 wk2JYJtzLybyXlhTiIhzKXE0/sbMuU7nBQA/qpwqVySBzq9D/PI5e/RAKWtz+Df8mW1zi
	 DlBEZ09KDWn04hDLqjAY/Ek747P1wkYZy9BgT/MB9MIF78+VgLdo5lcPW3OpHH/2o0rEB
	 36h6Z/FIoq34hrYLI7+25F7Hwr5zZzEM6EqPu2TwXarYyJZsa4oQaLx0vDisIReYTsCwc
	 cLscjVSvqSBm/HpUWLyGfNGMfRDkIQgc4A08JEmPLN8W6cmcB3KKj3gEqX709JM3U4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735094;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=fpkeeTdvZmpnDY9+nQLXekC54Fuz+Crm1yAB07X3eKw=;
	b=mZp8F/TrfZ6Jx5lteghH/jdFXSAQSvHObG1iVJV8RR7I2+lK1y2GI/zr0fgguYiAVR5I
	 4kKRzNtCr4sU5mI+Jxia88GePT/vZilttXfefYBThdPvei/29Hs5Os9pEDhLjIMLYdNym
	 W57fnIOvByoyxvZhxTsYXL0+jPbPsjdqkS5gqLH98uTLnGWvEeGYjlPRI2K/VihYIH2hT
	 Dhz71Qf6wdgwK6kkSDBKy7si5KBCn0AAdt68MMakDFhAk3yPgXOXKZnsVFJgujwwuTyyG
	 gBbo+wwMuI9JamPL2X1WJu3sKf8ZWGr3+/Drg1sWr/bRN81sNd8mr2Emp0UtEAJs6BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.126
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2126.outbound.protection.partner.outlook.cn [139.219.146.126])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB46606A31D
	for <linux-watchdog@vger.kernel.org>; Tue,  8 Dec 2026 13:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=cvNuttFeXBqRm/EzP0a1vPZjJrTQrXNae0Ee/ySI6OULc+Pr+RmJ/3E93Dm16/R/+INLvtrPm52pOKnuiyUU+rQHxGW0VS6tVAvR4OGVN9anHRfZuZE9kVXg40nXuX6ZSA02lZfusgbQe1OBhfEu8ZaEJ0MJCiL0jNIEdxpnhpIuYdGEc5SgmIrG5VBDvGbJXnPThWGqRx0Me3jrP5PpmcmZN2eUCZKq507KYnK/hHyp36O0zYeyTXIq16fic1uiJ4ySv3/84L6MVwkVA6XyHjmTCUSXu7hvzGa8wTmcqSq9AN3ykMlDOSbbtWuBlG+Kha03uRTAd2Y39i1Uob8OMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fpkeeTdvZmpnDY9+nQLXekC54Fuz+Crm1yAB07X3eKw=;
 b=kfbKrxoLLFVBAB2zJb67+TnO+059bSaxVZRnXCC16f0lnbj2O1Ua1pIjnd0fmAHPRbVKxXEkIQ0Rr6rlosARI0s110NgvVQQCCZ4GOhfSl54lqQbxzJ1rPWA/gSpV2ZiCOPGj78ytMbSQ/EgERIEdN+lmFXJUyfMgBs+HA7rX7hoKB/eJ9VIU6Be3cHOCqOjZk6A0uGtZmraJSIVL0UzKRaoUPLSrDZEvc/BpTOyGoB94Au8EYAs0XVgAog7InDLkkBvROUte8Xkbsm1tvCXnICCGzOBTrEmYnAkQ05BtBxrPkmLJ4KWqUopaKF7hfHuBHa2QXLsyvq6rIq5Gq3WXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from NTZPR01MB0956.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:8::10) by NTZPR01MB1034.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:b::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.19; Tue, 8 Dec
 2026 13:04:38 +0000
Received: from NTZPR01MB0956.CHNPR01.prod.partner.outlook.cn
 ([fe80::d8e2:3f39:6ae7:bdf2]) by
 NTZPR01MB0956.CHNPR01.prod.partner.outlook.cn ([fe80::d8e2:3f39:6ae7:bdf2%6])
 with mapi id 15.21.0688.011; Tue, 8 Dec 2026 13:04:38 +0000
From: Xingyu Wu <xingyu.wu@starfivetech.com>
To: Guenter Roeck <linux@roeck-us.net>, "linux-watchdog@vger.kernel.org"
	<linux-watchdog@vger.kernel.org>, Henry Qin <henry.qin@starfivetech.com>
CC: Tzung-Bi Shih <tzungbi@kernel.org>, Ziv Xu <ziv.xu@starfivetech.com>
Subject: RE: [PATCH v2 0/8] watchdog: starfive-wdt: Fix runtime PM and
 unclocked register access bugs
Thread-Topic: [PATCH v2 0/8] watchdog: starfive-wdt: Fix runtime PM and
 unclocked register access bugs
Thread-Index: AQHdbVinsMWcpEvzbU6dmJbdgLMwg7dTSgTQ
Date: Tue, 8 Dec 2026 13:04:38 +0000
Message-ID:
 <NTZPR01MB09567E7694665FE4AAE933299F562@NTZPR01MB0956.CHNPR01.prod.partner.outlook.cn>
References: <20261105190530.2371854-1-linux@roeck-us.net>
In-Reply-To: <20261105190530.2371854-1-linux@roeck-us.net>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: NTZPR01MB0956:EE_|NTZPR01MB1034:EE_
x-ms-office365-filtering-correlation-id: bec6c223-14ac-49ee-ff58-08df552bd08d
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|261009223027099003|18002099003|22082099003|10067099003|56012099006|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 /cWFqPvjdkmYxxSWrjfE88hm4UKiQgYSIwtZOz8eW5yTyJwy25hRPv5ejhH0dUWAutoH2fL6R3XyL+b0l0OKs7e7a/19lPXP/HWxu+QV8JIymS0mqov07ESaND8yAVAYpdwIjv2ua3OkpMdLJzWXkO9asYUhkAftwf65l3dJzql9yoxXs1IcHp90XOxJyMu9dgcB6DWjNWb1hgpn9b4KbZUZ95lrkaTm7oszF94oQKjsmwQQ4HQdbhr/mpYrn4ovbQupIJgF6lVRrfftVeG2CjeaowjUB8EwHsVE4+rAn45p2kRLlH9rItwX07ZapX+RVyR2NACHotC5aC7tFYfRN5p6Ka6896VQDD4bThfJE2UDyoeYosJWm3wm+KZnleNqngmGKfPVFSQN6BDv5DA1kAnRqbE+mi2npZk8MbJhJaCjzSpRPevkHFCCFL3sToD13q81R7NpHn7es2qajNo/VRydxC0KT0VUHUTnpWn6v/m96qYQEdRG6uP5f0VXb9S8H3aAoZGwoD776EzRhzT49RZRwDQNrECmR4+l/r/blaw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:NTZPR01MB0956.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?U90fJnN9Xsqthysa0k7OR90SzlLp24yHFfl32YgGZPGr+t56uVIWJy6EjSmB?=
 =?us-ascii?Q?sla+VbAuxuV90Q9z6BIAo6+tuAo3SBbGhxSD8YMfZEORchxJyDjs00NulmoX?=
 =?us-ascii?Q?nOjkDTCT7/6ZAAXsmClotHn/ECLyMBfMOazAeMhKR5hshqo91lkFC+3L+9Vs?=
 =?us-ascii?Q?Cq5fY1Inj4fDMHXc95h7xrWkW9MB6bevjCEtCKcviLSFxjQBMnFh56srklZK?=
 =?us-ascii?Q?Y8ITOrz8/R441qJePuzH21RuebXGGjYGm8p3TAbA9/3WLOwTnuB6qTpd6PlW?=
 =?us-ascii?Q?ehDQg5G9bAwpnVqkdL9vJW7cviCGuzvnmJJb/mJVEKohnkQVg1ijFsy4gnsx?=
 =?us-ascii?Q?ogXgEi6Ut409XzJ0wVIhzCBrOqi5SXSNXkvTZV5QPibqVl0DgJOYY6GG470c?=
 =?us-ascii?Q?f6RaDQ8IDZrUidT0DN8cA/4uEhmQUCHYWce0PcJ9Rgkq3Vf7NoL4EfZvnqgG?=
 =?us-ascii?Q?aEwIOeQ7PPFqkTh8QxXm7OdaO0kJAOjONaKlmIlD3boRt8Dbum2lgrwhpDDn?=
 =?us-ascii?Q?oOd6l1bwX3+m5LFnIXHmdAaMW2Giochk4ggysOTGf5f2S51XIqIgf6i5hcaA?=
 =?us-ascii?Q?LQgVnvyjySys2/tHRtvraAPZYqd93RoG27UGCvLLFa0jX4FFacRbGVn8N6IT?=
 =?us-ascii?Q?aOk06Tz+7LsOvva8Z2F6hxi0+UAZbDjV0QQ3KxRbI3vrwB/k2kSmKFyEjRC4?=
 =?us-ascii?Q?Q9C/PiUzLccZ8G4k4PodAH3/ei4l6Us7gCy1lpqi86aIqXnr64vmDmuR2Ev5?=
 =?us-ascii?Q?GDjOy52r43TWlwihNn4hBfPTHj3qcGwdflhkhzkyPC2yr+qinXnJL24tSoUu?=
 =?us-ascii?Q?RK5WPa4VGeELZ+ldXK+pR5FCSccP6mGRZUN7Hsg+u8kWu87LKortLel1DaWo?=
 =?us-ascii?Q?GR840gu7QS4UI3+Kn2AyLl4lLH8g1Ch2K49YvS0+gdFYYGgOCOca+4XrSd9l?=
 =?us-ascii?Q?gh0Db1ybJOi65STI7dG2188rFB/j8KXaoup3q5ygrKDJf9gXE9uaVEvkpFzL?=
 =?us-ascii?Q?nGBc71fC4e0KZm9C1lG7KFylmmlDce6f/gkT6vPkm32LMMu55PL0usGsysPP?=
 =?us-ascii?Q?lf/fDuvxgygLcipPKJIBuY5+ZJpA0oVj0v8u8dDDb5Dz/I3JZz9J2byTpEw2?=
 =?us-ascii?Q?vWnQ2wprlwXowYwHm1QjHG2R/wq0xlHP4ccMHqlDMWXO8AExd/BIfNeg6f+f?=
 =?us-ascii?Q?ZJxhlimK+hvyazmhY+1F/ve6Gcpphvnu3rmN0pAJhvvQWsTVWcPfG/Rqn7ul?=
 =?us-ascii?Q?Azdd3WHrppYy10iuCuMVScTjBKNN7fyXOSMLbul5W47qtpqV0vCy6wesTw3n?=
 =?us-ascii?Q?Uz/ZOjF70RDZYoHgrJw7xzs5BNWDvpsIHk25cFSvDI6isjLFUciLLy20Llj+?=
 =?us-ascii?Q?mxNm3wd8RrhcIR+WoU2Lk5e2II5PH14VGO83exVSHHlc9NMGDa+dhS/79v2d?=
 =?us-ascii?Q?+tiLLJoMzIA9WTvKy0cLEkEmKf+gpiPXDBo01K3RcbDEMINzK+YIMQHyNGnm?=
 =?us-ascii?Q?FH/xrEZIgVHHIHsxDtlWNdypwkURfRKmN+IjkQJVqKlrBuGiaQ7M3WJSeMZy?=
 =?us-ascii?Q?oIKtx3QnS/c6ZFHhtWh3RpWpdxe1DX7rLjUZK9bFlU5xzM5c9XJX7tehzjll?=
 =?us-ascii?Q?yB5RudZHmzP0OYPSyEP/j7KgPN2dUhXyr3OLEw32NmeRePIreJp6GytBDSSh?=
 =?us-ascii?Q?lHHKLhkC1rs4bvB2FOoWn0zQfZQtvDhgc8kUmCHQQsSsUkmpcGnrH+1nM3pS?=
 =?us-ascii?Q?73wCmFtxjw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: NTZPR01MB0956.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: bec6c223-14ac-49ee-ff58-08df552bd08d
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 13:04:38.0352
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ogu4u9cK4Vt/gAnNEP1MKpSQvX7YDT4dbgW5zDvOXH960kyf8IfTHxPeNUx/r4HTqeYqYX+ZYT2wnP0ZoXsC1tkEPMD36wC/lcBcykmcrcQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: NTZPR01MB1034

On 06/11/2026 03:05, Guenter Roeck wrote:

> Subject: [PATCH v2 0/8] watchdog: starfive-wdt: Fix runtime PM and uncloc=
ked
> register access bugs
>=20
> The StarFive watchdog driver (drivers/watchdog/starfive-wdt.c) gates its =
APB and
> core clocks via runtime PM callbacks, but has several runtime PM referenc=
e-
> counting, ordering, and unclocked MMIO access bugs across probe, remove,
> start/stop, shutdown, ioctl/sysfs, and system sleep paths:
>=20
> ...

Hi Guenter,

It's great. Thanks for your patches.

And thanks for Henry's tests.

Reviewed-by: Xingyu Wu <xingyu.wu@starfivetech.com>

Best regards,
Xingyu Wu


