Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.99
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796800309;
	b=nMmkSaaCAMcZRrCUOpLm3P7tc3LGMfNAZQY0irMSBTU7cTspEP3HgFRLXNNN3DlDTAvp
	 ILKiszPmYZrYRppQTWwMQOTNYorJrjonYSHG3/VULjgF2rqmPVvI4+rce8NSh+pI0Jnns
	 9fYFV687GXyCDjUaIqs2UwZm1TXlHXPNP9TlpHr2LoIoAoQ829Rssz3H3UUqYRGKdMe3A
	 991fvhR5ZFiw7oAwmWB9E7sdaJDHV/z8HdKGzDq4ahAhMRa27qbOf2CiPWfgdT//khDit
	 d7BgvjwVZl7b4rftGzQGj73BY7WP06z+r48EiGeb0YYR1T3GZakZ2aJ4YSSzrCbNc+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800309;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=RYuw+6F1IVreSvW1AOiq9GA/AXaOe3Bx7MS6+dshM1Q=;
	b=trzSjj7uxqfjE7YYgCeCP+VhtKafwZxzXKzN0NXj8EjbNF6KWDKK0qrdUwJ5ylpBpcnZ
	 4jpHIzNjdj+SWS88sGTZPLXQUMwm6T0b+18PTKTvgLjbi30QgvxugOlvdIUeDpHpiIfBn
	 wjXcbfKHH5jDpp5pE2PSj6aGXYv9m5KtxxKPEWS114INUjeh/8chxiBgVwvWWSAELV62N
	 way+oyDAkDFao0weWDypyKBbZ+mv4sYQFA42M11ZO2EGtuF+GvaegDgJbXYnlH1m0xeCk
	 ZfQ4GjyszkcPvmqj5y72JdZ7qHkQrICudhSjdYUESmep64+4qC7JDKCeO0/q384RBTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.99
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2099.outbound.protection.partner.outlook.cn [139.219.17.99])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 375B4606A32F;
	Wed,  9 Dec 2026 07:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 375B4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=VRZfZo3qlQTajA8TJPoGovYdxtRYcwD93tO+OtHjGUS1Cp7BPt7qSJRlC3yEXIKAkoudH6Rn9a7IDNyMM6D8bBaJjdwzV6YpAgkqaM9c0puBzkoCDrYo42HHJhSBOZO9GHfSwyFfcelwoOVsynQgI6lNqX7+c7XfE0/1YFZUbCdGMDb40Bemlol7Nn1dplMDEsnzMAy9lX0j+MGV2hbvcflBroKJpUSImOwesXaIVEyvNSvWciZPfTkzhp3RGEPxaSHP6w3LovreJbQeLfW50dp6Axk5pX7Wt+1U/FkKflLWB7N5nxs3HmGuLVHN3aLCgkl8b+Y/dalvaxBdaNhpYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RYuw+6F1IVreSvW1AOiq9GA/AXaOe3Bx7MS6+dshM1Q=;
 b=hj5iv2MDGu5ZJ3WFGVJGyXkmMfHIbSMeZFbCof4IYU0ZoYCUsU+FseoTfUjipwU423Np3sMUs6Mq3L+oYMRn4BicuYF9Q8Hr3M0eu9sPvyxhPLg506S2IF6ly3nKWWZQKVyorVYzsH4K0l4NdMtWCeo6drE2UVBpKpK54Y2czf7kqpyptshvLGwg0r2IS/E4a2LDZS0qroP5uyPuD7Pr1wxtm5n9Oxc5gI/iJxd+NomPafA+dd5O5IxxHgQYeBssSJLxwdp3WLnCT0BUJj3EpazPFuN+coBbqq6p5s8u4fmVo+JP9GmZhTm5IUTinaK6rrWmyhkJrGDXB4AFltgXKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:17::5) by ZQ4PR01MB1217.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:13::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 07:11:36 +0000
Received: from ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 ([fe80::6bb4:b4cb:348:9af3]) by ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 ([fe80::6bb4:b4cb:348:9af3%2]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 07:11:36 +0000
From: Henry Qin <henry.qin@starfivetech.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: sashiko-reviews@lists.linux.dev,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 3/3] watchdog: starfive: Add jhb100 support
Date: Wed,  9 Dec 2026 07:11:07 +0000
Message-Id: <20261209071107.774-1-henry.qin@starfivetech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <f01f8166-00d5-4fe7-b89d-902a0fddc680@roeck-us.net>
References: <f01f8166-00d5-4fe7-b89d-902a0fddc680@roeck-us.net>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BJSPR01CA0017.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:c::29) To ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:17::5)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZQ4PR01MB1282:EE_|ZQ4PR01MB1217:EE_
X-MS-Office365-Filtering-Correlation-Id: dcda1d1e-67b6-4508-966e-08df55c3a986
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|1800799024|23010399003|366016|376014|261022105027099003|38350700014|10067099003|261028144727099003|56012099006|261009223027099003|261022075727099003|261026121527099003|261026140227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	KAmwu8/X0tUyIIpRGcNb75tfymjdwA5IqOcKLGKxnRfU1PmP+58nE+HhkPSlJ2DORo3dQzvcNMTUvQJYX3p1XdbpGanH5uAQtV9Vk+0ngS4HDO07uyqiyubhFPHi/o5VSpsOXAMSg8wwmtKdBaRRttVOe7D7lpa531HKQYLp0vKH2mIo2sl3N185+u+Uk7s9kTblVl+dl7du8UPeI6VD86Ev6Yo4Jxdbl0G6vqDOqv2v8vCeEH+/26is12VIZm/imwSJkA3BJsAZPMkReJFIfNSEUD8mkfoupJBHG2eoqtqhcc2+ZGBjWMz/kaUfZMm0LV2TgNgdxwDO2UkdeWlZhA0WSCoX4jELzz4QREMGx0yr4QIXK2/plUzkhfxH4et/Gn/1MOjMtLwJtxT+gs/DsRBflefKRNTMFIZyWpq9SPe/vkmiO1h1I0BP2ujgLIaz6Bi7aOkFwXF8dF+FUoDyaCkRlOVn521CHxFwXETl+z+XGQUgXAOejHQnmoyE1OgRWvUXNmgZHqfVdf6lv2r61HrtwUsVZrNBdMePgCS7ZgOslNvU978GUsh8s8zi8YYt
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(52116014)(1800799024)(23010399003)(366016)(376014)(261022105027099003)(38350700014)(10067099003)(261028144727099003)(56012099006)(261009223027099003)(261022075727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?58QsBOVQz1uISnxj1xv1y1+6SUY2DhbI3eEBrUNzi2hk/B2FdCuRPNeKeo0R?=
 =?us-ascii?Q?No/Q5RhUfrsdaCtyBjMIxPvuSpFFXcKQED3GZ1l9ZGV4JOMzzT6XJ+aAoEp6?=
 =?us-ascii?Q?s1Td4QICTxNa+S5LlWzwWTvt9RFX6E+mblKAq9SBipdfZYFVwBwS6yAHozBs?=
 =?us-ascii?Q?96qxxGaBUvFQhc2TEOl6r6hOz1037vHZbeL6Gxalq0y9E/zSNIqkE5LCtDXb?=
 =?us-ascii?Q?+sFfPxlC+3UMLFiZvPcs59XF7b6X4qk5acZCPPXz9FrgnLp3ASLRzVMBz+Rc?=
 =?us-ascii?Q?HbbcbCZYWoCviETFVYMfhW7RjFI4n9LaF25iY8YNmbfrOr5ffe8w8NE3lvhT?=
 =?us-ascii?Q?mrci1/wLeOztbw/bJsF/2ngZwE0UM4SpZaopRv+b28f3JUdHfHgsirR5M3T1?=
 =?us-ascii?Q?/Sk//KoiL1LnRMHiRVN4JzciSQqGm5N98tU7zltu+c+NuZUyT8z/ssc0riP+?=
 =?us-ascii?Q?CFib6k1fadSPdxbizqOGto3JXamKqIfBECGUs0d/frFIojLMY9xzWA2uY/J+?=
 =?us-ascii?Q?aU2txsnMhkJ04896JGKxC1oVg4TXB10xgo+0iKx3+t2smfXUwic4UKXHooP6?=
 =?us-ascii?Q?0VKAqjYKLOJWd451HXR52QkiZMTRvXdbXXczmT1IYojSvI7Xom2zfhGAuMtV?=
 =?us-ascii?Q?ebWVL8d/BKzt+TGiBQcrS19KgpKYQ0LtE00ixa+3uqEpQ0sRxOwhH5b3z0BN?=
 =?us-ascii?Q?gXRo71OkGDAmHKKoU80JUK/+5DqHQYCXw9mxsSUdcG6TvtCHt4Ds+Wiaaqbb?=
 =?us-ascii?Q?UKAspMcscGu/zmPyuq/yD3ARBBQrF3FV47ecvBU980C1z7Nbz7Ax6eGfoXK1?=
 =?us-ascii?Q?iq10el8dxV7xQxMYrURi6bFxUC91BD7t4cg90gUXcjw/kVNFWGb4pVAbA7TQ?=
 =?us-ascii?Q?ZCs0UY5sSY8iPIobWixNDoFBmKtm40C1r6BWPH8dYZoO+M4fo9jBn2PAje5h?=
 =?us-ascii?Q?I54eD+vqysv5dcNxAfhCKE6j830Et5SComoybR4gRCauTwdCkqtzmiRyigcb?=
 =?us-ascii?Q?s/pxZK/8EsiUL4+Kn1Q5i/+w5g0S92VkFzzf+3hY9F0aAir/k7HOExx4DyJd?=
 =?us-ascii?Q?jgz2aaDhWzrIPmJIOWx8K6SMZamfghhyO4rKk89QcQosU94XPMaNHK10ZxAh?=
 =?us-ascii?Q?hrcpCmSWet0ApWPIbscfWmE43fU9OA7+Fiz57bvcbr0D3CKmxYaR3GpIhrdV?=
 =?us-ascii?Q?44gsWbSx+b8ZiU9udHXLdBBDl7FtHzuFtq2yfYwUzuZqaWYSdJKP3fPDoBxe?=
 =?us-ascii?Q?MxuGGrRlcgkimkfqDr0CsNWF/hDkFqObRSCTEFajTItEm83jX3JhGALwtgXh?=
 =?us-ascii?Q?tAt5KlTnkarlVq1xEGVJGyxtMt+XOxlFdqGQYd9ckQDVy7tKS3Q0zadklt7r?=
 =?us-ascii?Q?dA7mlSPV3gpoX0qrRgEMH+zZfbqZVySeHSR95pCOBwrbuKO9IUUM/B+Es8N2?=
 =?us-ascii?Q?fXCp68blTpVYci2U16lJW5LV5lEr46BK6RvvFH//xOlZcGNQWiJyvSGc6N9p?=
 =?us-ascii?Q?DUTlCocH4WEF90GPi4bV1kCPOKnFpRwn33P05d+H7LVYY6UioWqo/oXN+00B?=
 =?us-ascii?Q?3tLpsNKU5INx/2UnbRad//dd/KGJ6Oi+ijjm0ku7UoCLPz3dyupscX2iIWz6?=
 =?us-ascii?Q?fFEPBZjixD/ewpMz6lvhZuYclHbSVyjuFPNDZ2T7MA79wNRkSAtqHZpWiRCJ?=
 =?us-ascii?Q?GPWGgi/m743s1bp6gIWNke919FUG96ULzzIyp7EeCi3/8i/hSWR3USFAAVB+?=
 =?us-ascii?Q?Va0yU31CFntGim/q3OxVQjc05tak+ac=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dcda1d1e-67b6-4508-966e-08df55c3a986
X-MS-Exchange-CrossTenant-AuthSource: ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:11:36.3079
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8NFPcICGwUbK0nPALQfk9uZZqAWBnb8X2/wlY/pPHFk6PeFFku6RiOrDZP90ZObGSsRYvgg8V55qLJUhyecs/vTt38aB5CpyzoCcLqq9S2g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ4PR01MB1217

On 12/8/26 07:52, Guenter Roeck wrote:
> On 12/4/26 06:35, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issues to consider:
>> - [Medium] watchdog: starfive: starfive_wdt_start() discards wdt->reload
>>    on JHB100 resume
>> - [Low] watchdog: starfive: starfive_wdt_int_clr() writes RESTART before
>>    LOAD
>> --
>
> Those look like valid concerns to me. Please take a look.

Thanks, both are valid.

- Low: introduced by my patch 3/3. The restart key reloads the counter
  from LOAD, so LOAD has to be written first. I will move the restart
  key write into starfive_wdt_set_reload_count() in v2.

- Medium: not specific to JHB100. starfive_wdt_resume() is the only
  caller that passes count != wdt->count to starfive_wdt_start(), and
  start() then overwrites LOAD with wdt->count before enabling the
  watchdog, so the saved remaining count is discarded on JH7110 as
  well. I will look at it separately and send a fix as its own patch.

Both will go out after the merge window has closed.

Thanks,
Henry
