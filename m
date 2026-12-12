Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099693;
	b=oF8NXku8cdQMoX5d9AnOG4XFR94EJX/8KQkoV5BT6rDUFVaamEEhKiGnXMwN+2O+7WJK
	 U3BDcKUa1p87BJgmHjezDdVVUNYoGliDgEl1R7soQN82SDcGeXncHJikHRN/MNgn2aFLA
	 6PGvFJfQj86CYEKyD3xyY60SVMNjHtmIzAaUAALS9D1S6iOl2VWeJYAijYg3ZY/Lrc5Z1
	 MQ7sz2pAuZqoJTwiyh/rscfgptIIgST6o3NAXipkw74uhWP36zau65NZc1sODYyv+nbWY
	 WJTzRnjj0ZrjxKTWvde8dagVhPYGWfVAn9GL+cIp0BUYD+B6gMtGElxnWbGTP6f/wGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099693;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=DkRso5Kvl/c+QT8LQ26i8op9Dd5dLtRyUA8iavWDDS4=;
	b=cqINGwAIeiSOTWCHDS6TYYTe9rSXc0LmTCphMFRF18vTu+UWQz3/YnRk3oREHvUEotQc
	 mgrKOExrStjUYHsep7va7pWwNVuDbO+nLqPUiCG/WHo2jc+PoVC9NhW6gM7aGmC3gGSiB
	 kov/NwDpk9UOzkCzyxWMSGP0m3AdL5yN0iTAD5W9nsFnAl/qOCGwYqlgq+fPKehFN2eXL
	 mVWxqhOWjCJXeqdRpIgTSB4PqKqOlPpcJiayVyQYgS9XKhPe2OhKM5B/tEfjWHG2eY2d5
	 7CHQDxPQEuYqhpnAJf/VC78nkgU8oZAxCRZz5CGfqeJH8y8rXFLXV7xeRZsKW3LxDAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=fakzFqCM;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76024606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 18:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76024606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=fakzFqCM
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id cFDIxw97mAR1icRivxDtUC; Sat, 12 Dec 2026 18:21:33 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cRiuxbAHjl0cZcRiuxGuCJ; Sat, 12 Dec 2026 18:21:32 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b1d90ac
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=NqjzvuGjzk9uXfB0fZQA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=DkRso5Kvl/c+QT8LQ26i8op9Dd5dLtRyUA8iavWDDS4=; b=fakzFqCM2O+7ZSOqKw6hU8YpJP
	VJPBBJQ8B6BezJ5VvWlhz4tuhrDD26g/kgEOGxFFuMMVv8xsp29vKv7TZajuPii6Vh83lXBXpSNmT
	UPKH43ZOq4/XHUrWmYxfQzNzqdDCrgPjX7oM0lK7pOiPuJzKe3b7JxPkpswiI0dApitv9hEbpEUqJ
	O9U8AuzY0+1IKprd2G3nR/6Da1eC95r6F38qmH9kfAhb0cEZz+Aa3pJw0DI02s+xLMYoZfWydj+U1
	9DivFpnH8QcQ1/Q1C+7ws965W4/e1xozxzUQ6/uU8ERBIjC6mt5FhIhKd12vjsm+XlIdpa4OLzLJK
	FiBGMYBg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60980 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcRiu-00000001h1F-0lTc;
	Sat, 12 Dec 2026 23:51:32 +0530
Date: Sat, 12 Dec 2026 10:21:31 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Rosen Penev <rosenp@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Wim Van Sebroeck <wim@iguana.be>, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH v3 1/5] watchdog: orion: clear pending timer events when
 stopping on Armada
Message-ID: <de575178-7218-4efe-8f10-4d5f223a43ff@roeck-us.net>
References: <20261211221604.263555-1-rosenp@gmail.com>
 <20261211221604.263555-2-rosenp@gmail.com>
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
In-Reply-To: <20261211221604.263555-2-rosenp@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcRiu-00000001h1F-0lTc
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:60980
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 28
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMY0nVrpkWtFBElxAPbaluE9ullRs5z+9yFdUNgIjyoPgDIxdulFfO6NXZ5GLoY9HLlP9gIqw3/XUP2GqpdkRT3IqN6ZQq3Za0+zj6UMAFLMPDhoudvH
 S0PJZM5EhEEg7+W6zNUxuT5syZbWNJoF/JhinZRT6gQ2hoYNh/Hxls6ZyH0gswkhvXesp3bEu4FxYRqqoYSIOpAJRBw8xP2tUnnu73EMfYf58dR56vTlOkan

On Fri, Dec 11, 2026 at 02:16:00PM -0800, Rosen Penev wrote:
> On Armada SoCs the expiry and pretimeout interrupts are driven by the
> WDT expired and TIMER1 bits of the timer events status register, and
> nothing clears them while the watchdog is stopped. Probe stops a
> watchdog that is not running and then requests both interrupts, so a
> pending event left behind by an earlier user is delivered right away:
> the expiry handler panics the machine, and the pretimeout handler
> reports a pretimeout for a watchdog that is not even registered yet.
> 
> Seen on a Linksys WRT3200ACM (Armada 385) by letting the watchdog
> count down with reset output disabled, then loading the driver: the
> expiry interrupt fired during probe and the board rebooted from the
> panic. With a pending TIMER1 event, probe logged "watchdog0: pretimeout
> event".
> 
> Clear both bits in the Armada stop paths, so a stopped watchdog never
> has an event pending and the interrupts are requested without one.
> Only clear the TIMER1 bit when the pretimeout interrupt is in use, as is
> already done for the TIMER1 enable bit.
> 
> The stop paths disable TIMER1 only when WDIOF_PRETIMEOUT is set, but
> probe set it after stopping the watchdog, so a TIMER1 left running was
> not stopped and could raise a new event after its status was cleared.
> Look up the pretimeout interrupt before stopping the watchdog, and still
> request it afterwards.
> 
> Fixes: 463f96e0cdac ("watchdog: orion: Add support for Armada 370 and Armada XP SoC")
> Fixes: e07a4c79ca75 ("watchdog: orion_wdt: use timer1 as a pretimeout")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Applied.

Thanks,
Guenter
