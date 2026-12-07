Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640144;
	b=JU2dLJoFj2r6aeydBEB3DMrjQmoyuGMfX3n5bjuivnly6iAArGI6tGDJKpvIOFvfjv0x
	 WmkEsJr3uxd4POTfprHln7OBWBZfa4+BgQMbXaSInDD0mwXOO3utViemr7qmFlraAOBz7
	 KXg6XUM80q2TgSQshRtkG1YxlEVMLfjMubxTggUwfpk8KujIYnBnamhR3JCZDrK5CMOpW
	 rFLbiMDleDHImeSX/tO9/uE8BXpBudSdSiwvo3cC9A0YmXoGrCJKKR1WhTvB8Si1Qc2uV
	 d3S4Iq4IESyEHa6dstzuvZShcEPbRwiHPKskv7D2fKQT3sbacE/TQebVqn/JJaxJFZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640144;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+n76FaFUBlO0M3qD13yvqV1PBqmvVWXdpmtruEQaLn0=;
	b=ukbogAy2UocGhlQzFJdV3yXS3RYB2cvZmq6WXhSZSxApA1mD68uJWUQQrw9HFyagFMdo
	 67adSEEqC5xebNpaynML8U9/JPmYddEc/mVnqGmazH376swRKAK1eeGKpmOZDZJ6mu/4L
	 SQDvo1c4a4EnEPV7vaPjdWbXTim3a9qk7wM0Acpvk6p3zPyK4Xlq/jUcnn2A/MjEN9oR+
	 q3DajYe/WoIm8Fo/xzYl/uAb5eSy0gtVBd1glnUJlF0otBLcPd3MGAiqtt5AE/EGCPojM
	 YD97ohVdYG4LvKTWE9PPVg1KT7kYaUxntxJUzJWp6/6JLIUL4KiHdaR1TGZBys2YUCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sl9kzY+p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE0D606A687;
	Mon,  7 Dec 2026 10:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sl9kzY+p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 983681F00A18;
	Mon,  7 Dec 2026 10:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796640143;
	bh=+n76FaFUBlO0M3qD13yvqV1PBqmvVWXdpmtruEQaLn0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Sl9kzY+pJUXkl3luNQW1rOKB6Bcyh47yXSJfiE4wkY9qEDfm1i5yvG+pVUGYIPLsR
	 07mLMk4XKaSRFWZnYIoigkEK/X5FDyRb2m8S3e+cfzzx68GL+D9i+DP/bp8wmAXxub
	 csYFtezkab6SwO4sF4i8wltg9tvm+U6VF7wSMTgCMSgSEYopXDtDNxvCu7pRcuwbHn
	 Nq3vsjZvevfMnq6vPYxaAGmFH122l1F2VC7J1Qek0amoDnEWEXHtAVpg5tgVJ/Ma7W
	 /PEjCEwFA3VL6w1aVfNN2KUsQZ5Ihwkc36RTrfiZo03tqElrUXQJKXSR/vPXHGMrgB
	 PsMYMe2239Unw==
Date: Mon, 7 Dec 2026 10:42:16 +0000
From: Lee Jones <lee@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-kernel@vger.kernel.org,
	Jonathan =?iso-8859-1?Q?Neusch=E4fer?= <j.neuschaefer@gmx.net>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Aaron Plattner <aplattner@nvidia.com>,
	Adam Thomson <DLG-Adam.Thomson.Opensource@dm.renesas.com>,
	Al Stone <al.stone@linaro.org>, Alan Cox <alan@lxorguk.ukuu.org.uk>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Cavium Inc <support@cavium.com>,
	David Daney <ddaney@caviumnetworks.com>, Fu Wei <fu.wei@linaro.org>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	linux-watchdog@vger.kernel.org,
	Mariusz Wojtasik <mariusz.wojtasik@diasemi.com>,
	Nancy Yuen <yuenn@google.com>, openbmc@lists.ozlabs.org,
	Patrick Venture <venture@google.com>,
	Primoz Fiser <primoz.fiser@norik.com>,
	Serge Semin <Sergey.Semin@baikalelectronics.ru>,
	Support Opensource <support.opensource@diasemi.com>,
	Suravee Suthikulpanit <Suravee.Suthikulpanit@amd.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Timur Tabi <timur@codeaurora.org>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: Re: [PATCH 0/6] watchdog: Fix High issues reported by Sashiko
Message-ID: <20261207104216.GF12361@kernel.org>
References: <20261203173039.1142495-1-lee@kernel.org>
 <e6d3eee3-dca0-4927-80ab-065c9cbb614b@roeck-us.net>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e6d3eee3-dca0-4927-80ab-065c9cbb614b@roeck-us.net>

On Thu, 03 Dec 2026, Guenter Roeck wrote:

> Hi Lee,
> 
> On 12/3/26 09:30, Lee Jones wrote:
> > These issues were reported by Sashiko.
> > 
> ...
> > Lee Jones (6):
> >    watchdog: da9063: Stop ping worker on system suspend
> >    watchdog: dw_wdt: Guard shared IRQ handler during system suspend and
> >      resume
> >    watchdog: npcm: Enable clock before checking running state in probe
> 
> Applied
> 
> >    watchdog: sbsa: Evaluate MediaTek WS0 workaround after IRQ fallback
> 
> Applied
> 
> >    watchdog: octeon-wdt: Serialise countdown and IRQ state with raw
> >      spinlock
> >    watchdog: rzv2h: Avoid 32-bit overflow in max_hw_heartbeat_ms
> >      calculation
> 
> Applied
> 
> The others (#1, #2, and #5) have Sashiko review feedback which we'll either
> have to address or declare to be inconsequential.

I'll take a look.  Thank you.

-- 
Lee Jones
