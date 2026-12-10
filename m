Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884696;
	b=cnEt2kVffN8xas5sZYLlnYK4PtOq4HWKASnCnawpZJdiaXD7ebz4AAlSizWLa44I1n8h
	 uAgBFFAC9el24ul5LrkW+5wiFX9qZh71FIj8jecCBYGL3hLj8yssuX063jdxa/WHFde0z
	 DHmnmaVdncUcbcksV3hM7E4E1EHGg4wrBRW4zIl07cTo0Tnf5i0/mxQ+Ih5kGcZErAJIr
	 Rxq9Pw/HBdX3BO1Mm+URnXyd+4lfAcxXJ9dWHwjv1b0hl+jio4M4UjnBZzYdUEIYDnGU9
	 U0rkl7YDJsWgd+hMYmC6cSEyJncrb9f24paWc+/LiEEolF5h6FFC2dST9o74jUFJFhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884696;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=A4rbLt9GpWKiDJjMNpq3EFU6YThEvMQIErKl2+oBN6Q=;
	b=04Ukvt6XUgKlQ+vYflq4w63/1hlWUeE7mNpwja9hk13cKg4liFmhpza45SfDeOkolYXJ
	 ylqeLS2IdtEnMXCd2eVVoDPi8CejkuzdZO34aotjztj2T7nfuVY2PyJgHD8nO095hjk7J
	 MaPRPz/J89FfF1Xme6ttTNzlHp0xtgaQW4KJeUSDn9eAcx9ddEYon2vWvGde/OsYiYe0F
	 DuOC6RP4myIp0DAwXoI4q0GcMny4PXZXk1Hobhy6EFY72cHjNXcotyVjxqBLfC70Z/Ail
	 nxx3ZyzxOA9M7qvG0W0GNqk4324LgWH8o4ofZlyTZOiYwbIUoWBcTRgGhHc+ys4z51w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=nQKCLDvW;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBE1606A334
	for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 06:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFBE1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=nQKCLDvW
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id bOlgxZVxTX1kwbXnDx5hfL; Thu, 10 Dec 2026 06:38:15 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bXnCxiDI34QrnbXnDxgLO2; Thu, 10 Dec 2026 06:38:15 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b1a48d7
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=4oI8v3ZFJwW7ov0FtgwA:9 a=CjuIK1q_8ugA:10 a=ENiidslfg_8A:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=A4rbLt9GpWKiDJjMNpq3EFU6YThEvMQIErKl2+oBN6Q=; b=nQKCLDvW+fpMdBtWHPQH/UtFEQ
	sO5oIlfk9H1yp/KJm+J+q3LBsR84Xve7uL8Y3Xms91kl76kCu24C5WCPrxDYMHKX+KOkS3I5rly/F
	AKDWU8h3fN8rxcxcHbrTCHZs756U0S2/OmdGP6OA7ds4weLi6SqqRAsmZeih2L8GcnLC/vf+4/2TI
	sJ3wesSeQ8LnepfUJQGN8eU7Ct8JxRgHEuhg+xvJZQxhJFM1/6MAtNQmZX0tpliSO5oQzx7zGKqrC
	p6Xg+msjsYhKxihvLO3iG2H3dKVDjBQtwawbjAfMbzVD/L2E7MTj2+eip2OF8QbItZyzLdk6zDr4f
	ZoBM7Eng==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:39390 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbXnC-00000002lgJ-1z8M;
	Thu, 10 Dec 2026 12:08:14 +0530
Date: Wed, 9 Dec 2026 22:38:13 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Rosen Penev <rosenp@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH v4 1/2] watchdog: ath79_wdt: depend on OF and allow
 COMPILE_TEST
Message-ID: <a98c9a0d-33ed-4a91-8325-688854855874@roeck-us.net>
References: <20261210061818.306060-1-rosenp@gmail.com>
 <20261210061818.306060-2-rosenp@gmail.com>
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
In-Reply-To: <20261210061818.306060-2-rosenp@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbXnC-00000002lgJ-1z8M
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:39390
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfJ3Keyiuaet9ptDNBgP7V45gfE49po78HY3bIVhTRF/xTA8jga7TEfN6L1gHEhUlvgzsyUzJEED5EHaqwfl7NLIBsO09wZEQQziWxnXNuR30Rlp53pO1
 GWNaSXoyGyXBPA+Jvvf8wa+89jgjPS/mvpw4l6ImiG/Xy/2eQ/PVzzR6TU/PPXeWxXklnOKrYg6AVyZOSjXEkCcNfP0ysiCychAhpewAKEGyax19J1b2SUjA

On Wed, Dec 09, 2026 at 10:18:17PM -0800, Rosen Penev wrote:
> This has always been an OF driver. Depend on OF in Kconfig.
> 
> Allow COMPILE_TEST on all architectures, not just ARM.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Applied.

Thanks,
Guenter
