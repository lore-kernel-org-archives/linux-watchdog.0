Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099758;
	b=cODoit3/L61RoDgVkrH/nVs3iORvJzXVbCIgGXBABVeCABlK204BLjGMSo/Eshfp2Qmr
	 oyIyUC+cq89VziooRAPxES+bFXrssACBhNGDJpamQNMNtgkHM3BBlAKhbX0HtVrAgORW7
	 H6UUbZD5OvaoibznKjqLPq4inrHSIizXPXv+QCnvnKZMxEI09PkiNK0PiYjtY5P3EXrXM
	 dO1UwD7FaWJ6I3DCj4KLKIu1bg15ojLB/+TwHQbNNUbhEGnYgDh//S0fGV3pbPDM24L7v
	 QeM2/1oe1KqV883su4kiDhvbbuXH8+S0NGkvC66JsT7CX+80pDTYe4/G4sFOsaFxJrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099758;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=XXLduvpHYgpWXSx1u9ocKavdXVSlpB49AcAwT73Gdlg=;
	b=lyTQN+NRv7B2Y/UT562y3y4Hlbcs80smiKiJ3gZT/r97MmiDG1WBV7bw6UdQKLa7iDYR
	 b95Dw4P9h364pICYeAXywa4/TKSzOIuQuQWqyD8R5ygrjVQi4KSBbcSQxPEfJn5NNGPh+
	 AnduP9kJBEYLxh8i33zOpTGtGqq2efaEIaVd5zjSR+rnjgeEJLJUJXfTXQzC9Sr2oNDLP
	 K151ifY1ZoDIUeCNuGolkI4hITEWPlUio8CE0ZNa+yga0Ch/ROnO7rpParblRlIBjZTGc
	 zmY7FmPm4yQh/EMw0dSZa5XI34w1foQdh5WgTTMbcuLqWa6Tws2dqhjxX5ZtoeADSlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=tKFQEOZs;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716F2606A31D
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 18:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 716F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=tKFQEOZs
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id c5qexmCvoyb4YcRjyxVyyh; Sat, 12 Dec 2026 18:22:38 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cRjxxwmrZkya2cRjyxGChn; Sat, 12 Dec 2026 18:22:38 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b1d90ee
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=4gBmH6mHNkw5GZzpIpMA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=XXLduvpHYgpWXSx1u9ocKavdXVSlpB49AcAwT73Gdlg=; b=tKFQEOZsoN71/HcN7lZA6Vb05z
	ggWDSpK2RBoJASE0ZxQxIAOXKigp4BJywOCW46cR7VHisGIafjWds+5J9o0YUtcjYjbHVv3KxBdVK
	UBlIjpsqdhc2wrUnu/b01NtZM1TF162dYNkfkXSQtRUHdJkPrvgn5VfN6DvY8G6yAKp4nyPopaNob
	KltiiFA3hE/W70NrwILU1FP8yqq4oAKUCryjBOmH3xcGAfzDhnOV5l/KwJHOe4izTcR3NA4GS2P5S
	TWSHKTDNbglfcTo4ZcbJTv1XwrAvgZFzIY5n+/FSonHmexqsInWmMm6rHQZvKaulPeiewQqbE0Yqr
	DpOdEUhQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:49222 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcRjx-00000001hgx-1bOo;
	Sat, 12 Dec 2026 23:52:37 +0530
Date: Sat, 12 Dec 2026 10:22:36 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Rosen Penev <rosenp@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Wim Van Sebroeck <wim@iguana.be>, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH v3 3/5] watchdog: orion: apply a new pretimeout
 immediately
Message-ID: <1e26e969-15d9-4248-a60b-84fa4495a426@roeck-us.net>
References: <20261211221604.263555-1-rosenp@gmail.com>
 <20261211221604.263555-4-rosenp@gmail.com>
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
In-Reply-To: <20261211221604.263555-4-rosenp@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcRjx-00000001hgx-1bOo
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:49222
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 44
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfHs7hYb/PgFIffmCtL2grAQz13DZuiZADI2dlSJ72IjVZEIkhAxdUN/dhUw3RN40Vl/IhtD9wZZwdmj7Z0YaAVibRHaJDKIqWEcM34ymn0doijM0xcGA
 /VIrK3H5kRneBpIq+KDZ3g4jHaSzrHXZi6zG78Ke/OTLGp3KqBsUhpROvCcgiIZ3dcn330Po4Y9+Gkgb6FRiQ15gMxvgGsCb1OsajVRuyHBCSiva9pTwwype

On Fri, Dec 11, 2026 at 02:16:02PM -0800, Rosen Penev wrote:
> Without a set_pretimeout operation the core only records a new
> pretimeout, and TIMER1 keeps counting towards the old one until the
> next ping. On a Linksys WRT3200ACM, setting an 8 s pretimeout one
> second after pinging with a 10 s timeout produced no pretimeout event
> before the next ping, and setting the pretimeout back to 0 did not
> cancel an event that was already counting down.
> 
> The watchdog API only allows omitting set_pretimeout when the driver has
> nothing to do but store the value, which is not the case here.
> 
> Add set_pretimeout. The pretimeout counts from the last ping, so when
> the watchdog is active restart both counters with a ping.
> 
> Fixes: e07a4c79ca75 ("watchdog: orion_wdt: use timer1 as a pretimeout")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Applied.

Thanks,
Guenter
