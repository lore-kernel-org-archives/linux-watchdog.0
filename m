Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168458;
	b=Xu3jeKt1rRY4HSKccR/IprLzXiUEjDchmz19J38nbhtljkqrsCnk+FzfHi382XhKusL4
	 lc+4OfPZ/wmFvvBQ3xv3+Y+yon/DlR5V6/DB+EhZEiQGhTGUNI36YPoEPeDE/OaUzDcl0
	 KPYWYa+s1Qt9+7efDOoKqjHpv+sc/UFSYQg1nFpQMIfoIIDMMmXf/Cp8WaUGMOHHWjL7N
	 Idfc4n9Zd8twNldFuZTlleNSHZvg1XqG3c+kgk8eYugPM4Yyet17tUIbdygXJ8AL2yt5P
	 uKuq3dYUj/JH0y3Icrf86iuKf82+UxdxF3kLrfV3x4AubbTtu2qZjgFRGvrDELFloqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168458;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:X-Source:
	 X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=5oT4I/IDVFHuGQoeCxGBeOBaCok9indgcQ46VGwa3JI=;
	b=rhuMvQ6JtqpDGVqG0fxlFHhklNRqUKfS+l18GAyF1QF9s2/2j2AIKdocCOoFw5QzDQVD
	 i42Zf1SWJCvizUSnpf41hTxkdJjcyEPg1nBdihbxpnGoRChQlQe8Lbb4+lRjqQuGhOAWp
	 cjCo0v1HDWhowhfO/ttTTHnvQ7MeX/9ZS6w1dOeaMatt6qlrv2zAlGiqHAfTDtP2Wdmn1
	 Zk2+KMPW2DiB5nIQjevaYvi5KZPF2zGOYmhTaG315ExXDwaP/hypdGVdYD4FG5zWD12Zc
	 wpJMwLGkoHRI8pFere3ca2Drlq0uCRcPrv6RWqXsckA29zj7tDwRZ2ZCHBFw7Gw2Ing==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=1qvtXIkM;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E938C606A322
	for <linux-watchdog@vger.kernel.org>; Tue,  1 Dec 2026 23:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E938C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=1qvtXIkM
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id YTG8x6UJFAR1iYXSzxk932; Tue, 01 Dec 2026 23:40:57 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id YXSyxnEEguJrPYXSzxM65E; Tue, 01 Dec 2026 23:40:57 +0000
X-Authority-Analysis: v=2.4 cv=WLZ/XmsR c=1 sm=1 tr=0 ts=6b0f5b09
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=xpxefOxew168TlSVL5YA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=5oT4I/IDVFHuGQoeCxGBeOBaCok9indgcQ46VGwa3JI=; b=1qvtXIkMWIlo
	45uj68kyyHm3rPZ5M5nuINEKGN3RVjGx5HBauR6D2pjKa/5z1HEr7d5eKfE0JKZvLZA017HTNR42W
	RxZYYoUHTbpJ6oQxJeGdPGpqzgZHTfrZWNJjcIM9q4yKVoGn3TJxRwF0e6k1yQnoHD2QZtzscgrJT
	G4ivYE4BcZwbFD8+ZxFzrDbJHeSWV/ooXnHJ3/NndngetSMcSEJ7tyk/Q+Tap6wDtwBJ9qy0p0UC4
	PKeFCswKlYUUpE1kyMp/SZiXA2CyvunhH8LIlqxgzCfJS3S2HUEmG8OqrkvuJDUKA22wPlaoVPYoB
	pgD/1ikLFuoGV6/24HacOg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:43040 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xYXSx-000000035Qx-05dd;
	Wed, 02 Dec 2026 05:10:55 +0530
Date: Tue, 1 Dec 2026 15:40:53 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Pali =?iso-8859-1?Q?Roh=E1r?= <pali@kernel.org>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>, Marc Zyngier <maz@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/3] watchdog: max63xx_wdt: Add support for specifying
 WDI logic via GPIO
Message-ID: <4c3fd749-d013-4b7e-95ce-2ddf5b59447d@roeck-us.net>
References: <20261124050118.87944-1-pepe.schlehofer@gmail.com>
 <20261124050118.87944-3-pepe.schlehofer@gmail.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261124050118.87944-3-pepe.schlehofer@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xYXSx-000000035Qx-05dd
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:43040
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 61
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMWmXpF+KNJoFZROb1q/1px+VI8GsI/aSxMfRDQqmTKfXG4wyE8vYTSp8c81l2bYNJ4oXHVmRowfciZbEh4NHdj45WzTWByzNFgi3NB6uo3cNrzwIRGO
 dJ6qu+x+5GuNsUsoErmuX3MdqdEE/4hJo5hvraE1rNVOyJueBlCKb0yxigegdCouu34w9LENk+B9AUxDGs0TGMaiw54Bgf8RvCgKsCV9atmL5hfPm2oD4PXI

On Tue, Nov 24, 2026 at 06:01:17AM +0100, Josef Schlehofer wrote:
> From: Pali Rohár <pali@kernel.org>
> 
> On some boards the WDI (watchdog input) pin of the chip is connected to
> a GPIO, and only the SET pins are mapped to the register.
> 
> Take the GPIO from the optional wdi-gpios property. When it is present,
> ping the watchdog through it instead of the register.
> 
> Signed-off-by: Pali Rohár <pali@kernel.org>
> [pepe.schlehofer@gmail.com: use wdi-gpios, request the GPIO as an output
>  with devm_gpiod_get_optional(), ping without the lock, include
>  linux/delay.h, update the header comment]
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>

Applied.

Thanks,
Guenter
