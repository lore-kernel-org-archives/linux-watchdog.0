Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346517;
	b=aSUIP8r7LL5pJ8YGOZ5E2vMMbzSs/TGimfUG0VWuPtojEZhbix8MGYozHszVQyyIe+jA
	 qrIqE9h+OG58AjCFZpnty0lAC0emndDv5dznU8DeFFLqL/oWTwVQ3+Yi/p7CvuRfzO3Yo
	 i3SN9FNN8futySaemSHUbNzscQcsGAP4V//64j+LszFqeJ3NhNSw/lgGBlNWfA3FZ/Bet
	 SpY5cMPBozzcULad3WfB4/UfrizXm0J/cUfbVZ373Kf//FxsKyijuf9udHMiNNNZZOh3s
	 dJM79Uo+WXJxagDtEJtGc5EftCLkWX32YUSZBMTvKJWPrhWa0XtnbFMKUd3IIXOwMuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346517;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=BSaj5AaTu0WLAORTqicTYdi3M8cvvHzCA6RvZLwjDF4=;
	b=4JvwvpdTnFa2BUr+vyk1s7FRqQqJt7b5SSl+k1NfdQjVF9HphWq/1FKbpcHOl26fu14q
	 tR4v6MyC1xYaAic2XJiKBNiOHeGOApjvLguz8Vjg3sWIE0w1wtLfWk1PFpetRJboIAJd2
	 g9/pG8yMKU+zcNhMTC1+NvZZ7UJ6yuFjuDOtMHT4fNCMobd1WBCWlQTMHA5LJYpOHdOZw
	 pEa9Jux95Ye9d/2szMdRJfRsILPkBD1m02gVNC5gKXiDP5nwyCrFxnS6IhPYhjrHElSf4
	 LcdEANIE6LrQ5uCjOzTaGivkgrVvt5ZHmCfYl/HcJ96e7IFpsXRLe8dN4fgIJgAlJhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=jry19GDi;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFFB606A332
	for <linux-watchdog@vger.kernel.org>; Fri,  4 Dec 2026 01:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AFFB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=jry19GDi
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id ZEqPxANAlyb4YZHmvxNABR; Fri, 04 Dec 2026 01:08:37 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZHmuxF4ecXtLnZHmuxRxpz; Fri, 04 Dec 2026 01:08:37 +0000
X-Authority-Analysis: v=2.4 cv=fPQ53Yae c=1 sm=1 tr=0 ts=6b121295
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=qWU8erkOVkHgsGIoxtoA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=zZCYzV9kfG8A:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=BSaj5AaTu0WLAORTqicTYdi3M8cvvHzCA6RvZLwjDF4=; b=jry19GDi1z2e
	PYJ4UNQlTl46qZ1eIyHoK5TQS8nWL/9fvmkYmY+dHZiJKp2esCG/TSmF6qvwo/0VvON49gb8iWEtV
	kd9PG+H2b8qiPddLN5VFTUVNGVdHUSBZ8muAmNnmca7Op2rCU4fwynBZfKmzotGa7pzc2jZdf4+iq
	36mUjgOjvqwXiXfMRH9hcddwqPmp39tX2DLSVfnUWI9scF9hJAg+jugZXTJBpynYFt5JMizVTaP/w
	4bfNGwvQrv5Jh/F1HY//OEzBYIurCc8X6662noUHY7/ivF+3E/SLxy86O44khtToh2yVMiDLJTBET
	frMt3BjipYXXNiS6kOyqyQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:55800)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xZHms-00000003Euu-3rFs;
	Fri, 04 Dec 2026 06:38:34 +0530
Message-ID: <e6d3eee3-dca0-4927-80ab-065c9cbb614b@roeck-us.net>
Date: Thu, 3 Dec 2026 17:08:31 -0800
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/6] watchdog: Fix High issues reported by Sashiko
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, =?UTF-8?Q?Jonathan_Neusch=C3=A4fer?=
 <j.neuschaefer@gmx.net>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 Aaron Plattner <aplattner@nvidia.com>,
 Adam Thomson <DLG-Adam.Thomson.Opensource@dm.renesas.com>,
 Al Stone <al.stone@linaro.org>, Alan Cox <alan@lxorguk.ukuu.org.uk>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Avi Fishman <avifishman70@gmail.com>, Benjamin Fair
 <benjaminfair@google.com>, Cavium Inc <support@cavium.com>,
 David Daney <ddaney@caviumnetworks.com>, Fu Wei <fu.wei@linaro.org>,
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 linux-watchdog@vger.kernel.org,
 Mariusz Wojtasik <mariusz.wojtasik@diasemi.com>,
 Nancy Yuen <yuenn@google.com>, openbmc@lists.ozlabs.org,
 Patrick Venture <venture@google.com>, Primoz Fiser <primoz.fiser@norik.com>,
 Serge Semin <Sergey.Semin@baikalelectronics.ru>,
 Support Opensource <support.opensource@diasemi.com>,
 Suravee Suthikulpanit <Suravee.Suthikulpanit@amd.com>,
 Tali Perry <tali.perry1@gmail.com>, Timur Tabi <timur@codeaurora.org>,
 Tomer Maimon <tmaimon77@gmail.com>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Wolfram Sang <wsa+renesas@sang-engineering.com>
References: <20261203173039.1142495-1-lee@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <20261203173039.1142495-1-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZHms-00000003Euu-3rFs
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:55800
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 47
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMymESVE4VStm7zAk2++lM9tGz1Uxl1rodjzCW2rRJgkpmmwVkPnICLKN8YKbZlJqf7lsdVZd/piMApHWAj62C2sHXbOpo+40t4xgaASNatK/Rk4n40B
 RERgbuxTnnMM+nmF24JGtWQ4i/YqjwNuCtp1hCr39d0Zi01iw5Ur2kLutDUFwWLwlUs6RugOYcENJIoDIsLXrC0fwP3mI9+kzMTI3S9uIOsP/hRYyzhJ77LG

Hi Lee,

On 12/3/26 09:30, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
...
> Lee Jones (6):
>    watchdog: da9063: Stop ping worker on system suspend
>    watchdog: dw_wdt: Guard shared IRQ handler during system suspend and
>      resume
>    watchdog: npcm: Enable clock before checking running state in probe

Applied

>    watchdog: sbsa: Evaluate MediaTek WS0 workaround after IRQ fallback

Applied

>    watchdog: octeon-wdt: Serialise countdown and IRQ state with raw
>      spinlock
>    watchdog: rzv2h: Avoid 32-bit overflow in max_hw_heartbeat_ms
 >      calculation

Applied

The others (#1, #2, and #5) have Sashiko review feedback which we'll either
have to address or declare to be inconsequential.

Thanks,
Guenter

