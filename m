Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795889374;
	b=gKmGeuW0eeRigtmlpsHM/CPH+O/lhA/mbaIwUmO5+27JmlwQTX2yA9Qb7KkWoCtRtkmL
	 90Fc8eFsprK4JlnVbuGM4JhsNu4uWBspEd3Tsm+bDtATfTn5EtjW0q9ApeDh3qRE4CySY
	 3pUTWfti/kjzl/auG5nk3/ZR14h9ZCe9yTU7i1gcvpe2sLFdHOFtx8J5mYyL1L3TUTskg
	 hep10o7wTbVxfVFEnNbYZcR8qyMPS9tyvmGtMCMzHF4PbSQFytAOjcqQjtz0Jo1+20Rga
	 E8kRPgYM3cIJRL2rCN3X2n5MQ3U47cDzbsN6MHUH777Kc/c9vUmrbUzcyZaLH5nFumg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795889374;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=omrtYr/6bfYwBc/Bvfb7B8Iw5qhcwbeKeZ+pc7pjD1Q=;
	b=KBR3tmloIQQEcYEzlaD2qPNaJykgKGsNYHADDbF6CeCqmBcJqDEa7nbi60mh+YwtzWuR
	 Hoa6L8vKwJvCxZBopLxI/P1wDypPqF6x/ta07xc7jCsP7ROz88+n91gmPUDPNmg/RMBnb
	 tJtoFX6w/WDmorWwx709eTUSG+JQCoQy8g00RGa6Ezva82xevRFoIerjCX9u5g9lPDTyr
	 GKijP+K2/XYDwUue1Dpx6R+wMO3Mtlw21gC4fwnM7zGeMGczbzaWlzhW0Xk+BLaqH4zbp
	 nBTnEJUao+8Braa0imEPIOp6fpROx7nV3ObD+/TMo2oXiEvJbYp/9yZ8kVT1osbqkBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=5OC7zzzc;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B07606A31C
	for <linux-watchdog@vger.kernel.org>; Sat, 28 Nov 2026 18:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B07606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=5OC7zzzc
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id X3zAxgkQayb4YXMrdxb4N4; Sat, 28 Nov 2026 18:09:33 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id XMrcxdzgpxmi7XMrdxvSPS; Sat, 28 Nov 2026 18:09:33 +0000
X-Authority-Analysis: v=2.4 cv=KuFN2XWN c=1 sm=1 tr=0 ts=6b0b18dd
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=zJRp6_cAMcgA:10 a=M0FbrtG7MMAA:10 a=e53pv_uEAAAA:8 a=_jlGtV7tAAAA:8
 a=VwQbUJbxAAAA:8 a=JXReLD4tIqyDDI-VH1IA:9 a=i2WUat-zol0iyFTidwVo:22
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=omrtYr/6bfYwBc/Bvfb7B8Iw5qhcwbeKeZ+pc7pjD1Q=; b=5OC7zzzcLpNQh7qNQknUuDT2SJ
	3vhdvFP8FHSmOJar7bolczT8fBZmjLdZ/XV2nPmk7jx2lbIv8LxdMeBa3cPDgDFB/hxlOF+cLse9E
	rxFeGhNzCRUKHmRK1Dkrve4bYlXjVUq1L8zvnOXGlv6M1rMpFKTp2C9Yst7P88JlKU6+Rjo7KuboC
	gIvKapX1tKdWgwjQMuKaJUe5gT8vWdCQLd3fviNv/j2rfW2bYLns+Zz+kJzkHmV+2tDJBmeAnJOMr
	cPoLBBWX7X1TYNGotM1Cv3y+8nx8GkdW18ZC8Tp1pdqg/b3NCaMYwEZwmYpbZu1qBKWYuq21GUIsi
	1l/Sqfaw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:50514 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xXMrc-00000000Iuy-30SU;
	Sat, 28 Nov 2026 23:39:32 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-watchdog@vger.kernel.org
Cc: Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH] MAINTAINERS: List branches associated with the watchdog subsystem
Date: Sat, 28 Nov 2026 10:09:31 -0800
Message-ID: <20261128180931.999563-1-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xXMrc-00000000Iuy-30SU
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:50514
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfHpsbW7FNErXFg6P7x2CpwERXG99rj+8yRWBUNlwNzSw3uKvF6ZhuFwuYqN5iCQxcGLBVLyTOgpZoB6LURbam7renAhUr+WtKmTVnIW3cHNYbyxLoG/r
 5P3fnEPpG97e6p24uLhBUwq41W82QLX5JzBIdI2P4siAA0/vyZZybqZshDyA3NZEWJsesBwjFvCa3DsrUlnjY4Agd4mCpkGCJWBVtU0YYsfapF+jQNjoZNa8

The watchdog subsystem uses two of several branches in its repository.
Explicitly list the branches associated with the watchdog subsystem.

Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 MAINTAINERS | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index e6d4e58b33ae..e49fac2b0b24 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30156,7 +30156,8 @@ M:	Guenter Roeck <linux@roeck-us.net>
 L:	linux-watchdog@vger.kernel.org
 S:	Maintained
 W:	http://www.linux-watchdog.org/
-T:	git git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git watchdog
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git watchdog-next
 F:	Documentation/devicetree/bindings/watchdog/
 F:	Documentation/watchdog/
 F:	drivers/watchdog/
-- 
2.45.2

