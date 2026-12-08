Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765510;
	b=dHL+xC3Xe+THJKBDa73OaUvcwwzV96bZyRd+WNpos1Z06hGSNt4jOgCor14VB8KNqB6A
	 JAYC8KmYdKG78n4jHR5mdV31c91HYozeuF9WNI65nRA3XDNm3M+skg3AlwRedGiSch7o8
	 pr0mR8jaOYaA7KwQ+mwN2CBiVYqt+LAyViQfNzpj9k+WxPplQOZDXXjdnM3EsocLx4Wde
	 RxjTaJPLl7mjrdPTWQ9rQ0afcUGCFdnkz1RvoCxpjCp+sd3augWDzHHPsSD8KrjO5Iu4K
	 mF3sg/GS0JxlNXxcdeq/Y1fLnj5TlTghwX30LA5pl9sCF+lFauB80s01VuHP/QjE3kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765510;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=HO03eOOafdolLuVznP4ZR+aArnVisGO5zLbeTBHgWLw=;
	b=4+6hrs2DdDE/vKaFZnB3B52fYrbWfAXCO4HVj45Zgruk8VVFv0zqYwYoDMefpEoQNiDe
	 ab2ARFrQRsHjyBIM3lhcfJweTBWRCcj8U1+Xm3B4b3MRUa2ZSA87IW9hErMWkm8QnqyPc
	 8iOMqQJGSHZHQ1kBJtxXxRf4dErEFQV2eHc3dmVvQB6J0QesTS4XGiImhR3f09N52ggLR
	 EBrvTJKOF26K2yBIWoP/EPebhjSCzuIJ0aPY41Eh/ddT/R9cJeMOWvVLCvLv65r0pu8Sh
	 lXz2Cv6mZjjIjiquEHjOcxKBRcDgvszdYa0P9Ax0IbJqFZIcqoKcAd692oVLM212BhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="hY1k/4mu";
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40DE606A339
	for <linux-watchdog@vger.kernel.org>; Tue,  8 Dec 2026 21:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A40DE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=hY1k/4mu
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id azTwxeaBmAR1ib2mrxg25W; Tue, 08 Dec 2026 21:31:49 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id b2mqx5cO1YsqSb2mqx7PnK; Tue, 08 Dec 2026 21:31:48 +0000
X-Authority-Analysis: v=2.4 cv=PIAP+eqC c=1 sm=1 tr=0 ts=6b187744
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=VwQbUJbxAAAA:8 a=hAkz-B1ZolwcbsbikRkA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=HO03eOOafdolLuVznP4ZR+aArnVisGO5zLbeTBHgWLw=; b=hY1k/4mu75x9wFcDg7k0zPbNw4
	fY43bVdFdkCd7tTOTa7U+5t2W3OFWENDiPM3DN50fkDURujkZfHO8rvgKq28sHbHQco9Q5JdBY0CP
	dNuW7jtRn8ODXHGi4NgYkf1qBGkusO7191Q8OJ/L8DCC1S5swO5kOspY4AQu3kFZD2AXYFekp/Rw9
	nFqIJ70zglADFVhYb/o7YVASeHXj++7nIER3OZcg4BtwQRWLskkDQ4F3PBNfXs3JLpc1XNyp68rPS
	ZYeapetNRDKbSyyvSE08PJoeZkLKW0M88iDu1Eb4yTwtLK3/anNuopP43P5DQoLFE2PNDuVy8qlSB
	L6S+cT+g==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:59690 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xb2mq-00000002tYS-0pYi;
	Wed, 09 Dec 2026 03:01:48 +0530
Date: Tue, 8 Dec 2026 13:31:47 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: James Buck <jbuck2005@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-watchdog@vger.kernel.org,
	James Buck <jbuck2005+linux@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH] watchdog: sbsa_gwdt: restore WOR on resume
Message-ID: <e633910c-522a-4792-ae5d-8633056f6eec@roeck-us.net>
References: <20261208-sbsa-wor2-v1-1-d286d54fadd6@gmail.com>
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
In-Reply-To: <20261208-sbsa-wor2-v1-1-d286d54fadd6@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xb2mq-00000002tYS-0pYi
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:59690
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfJ4Ajhuc0GSaaW+4sNNeOUBGiMhBiZc1HpN0thLmYJVlaMS31Mjg/XUz9Y37mLy6w6mzWdGtPZRJwCFZSL9xGV8AcPnboinZnfu8fiWukzlsOGaXDDub
 nKk+Zv9/qYfImIyRFdaim+DGs6zK/mSzfnunOX1O8jAyZCE8EH36874iraqbL3dKe4uT/9Cz5oR930aOwzut16MwvG74z/XUg3evgy9IGr8cWdM/Te10Dabf

On Tue, Dec 08, 2026 at 12:59:19PM -0500, James Buck wrote:
> From: James Buck <jbuck2005+linux@gmail.com>
> 
> The driver programs the watchdog offset register (WOR) at probe and
> when the timeout changes, and only toggles WCS.EN across system sleep.
> It assumes that WOR keeps its value while the system is suspended.
> 
> The SBSA does not require firmware to preserve WOR across a system
> suspend, and the firmware on the Orange Pi 6 (CIX Sky1, ACPI) does not:
> after resuming from deep suspend (S3), both WCS and WOR read back as 0.
> The watchdog is disabled at that point, so nothing happens until it is
> next enabled. When systemd then opens /dev/watchdog to arm it for the
> reboot, sbsa_gwdt_start() sets WCS.EN with WOR = 0, the watchdog
> expires immediately and resets the system before the kernel has shut
> down its devices. On this board that happens about 0.2 s after
> reboot.target is reached, and the NVMe drive records an unsafe
> shutdown for every reboot that follows a suspend.
> 
> Program WOR from the current timeout at resume, before the watchdog
> can be enabled again. Writing WOR also refreshes the watchdog, so this
> is safe whether or not it is running.
> 
> Tested on an Orange Pi 6 with firmware dated 2026-11-18: three cycles
> of two deep suspends followed by a warm reboot. Before this change the
> board was reset 0.2 s after reboot.target; with it, every reboot shuts
> the NVMe drive down and restarts normally, and the drive's unsafe
> shutdown count stays the same.
> 
> Fixes: 57d2caaabfc7 ("Watchdog: introduce ARM SBSA watchdog driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Buck <jbuck2005+linux@gmail.com>

Applied.

Thanks,
Guenter
