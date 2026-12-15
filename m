Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372382;
	b=F1mzBuVJpHQHIddVZJEEd3n58cVikNmDkW0FUnn4nYfVNfX4Jop1X1nBIG/24u0mZaXc
	 o/1KuwGWHPjNrr8PdhUoY0Qsb7S/TWBXCTvphOWRjKVU1ZQCUN2GbyJByQ2+950+mJy6m
	 tprSWLkiOVs37tr46a+SxhPEbRJ1L2AGOCYm9lmLYQPPwqTdRO/EKpkVqPm7i6rT5cSFy
	 ckyXqzYQJeMSFjU/Enqv8uGfKJvz5fsMvQ2mcuWaPhZHmQKF1zvlirYJLaK6xs66UL6yP
	 JRIlFOLh3lFbKrGOnpYIvk9MUgRPVQoKaosQGD1GXo1YEbPxqNah0w0cjAC70hfbE3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372382;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oQ3lipf9DwYguxeCbvOHNbsW5mnNflzkma1LsPHtotU=;
	b=dWz8U3cr+AlKetVefym446/HWR7BkaKxbo0woFWpI8oJbuKfeRqR9XNVkjeVgTjg4nkr
	 C3H+0rg89NQGO121JlQHe4ZGMplSXtMS2wJt345IWmzL5o7MY9h0YFBE2PudmH3hATa0/
	 ye+n/bvW+2iflpsyt9rtkvZRqCJsSHOiJ/lnVUt7Yksdow7obzCe0eaX6g+9wtsVu5ZfM
	 g0K2PrcTOBUDY79Mq9cCb2RC+1riBM8DM3hoaQrotPjZ9TX/fhI5vVUMX+Jq4Z/in6DfP
	 OXRpCBA19HIbNgmNLGsWgYPk4PvMOFkdjqWgeZ9nAaoAriXGhOJ7sbCNKdHkG13rFMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P6KE41ei;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Nng8uSjn;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C1C606A324
	for <linux-rt-users@vger.kernel.org>; Tue, 15 Dec 2026 22:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C1C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P6KE41ei;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Nng8uSjn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797372380;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oQ3lipf9DwYguxeCbvOHNbsW5mnNflzkma1LsPHtotU=;
	b=P6KE41eifk1Ou2OxcOTnZS60pUNVSFvlDt8WFeVDHdcRQOY2xDLTkRxiWl1xUg+FPualhZ
	80gYz5cHYH8ZtHUbFfasl0YEgGNhjV0Kbhd0DWoctTd9CAOG+ueZ4fBbTWJzK4I38X5R1V
	tpXs/zd9c1r8Y4w4ExN0WiAhLHeBpyE=
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-414-b_iJjEM_OYe6h1K8qaTZew-1; Tue, 15 Dec 2026 22:06:18 +0000
X-MC-Unique: b_iJjEM_OYe6h1K8qaTZew-1
X-Mimecast-MFC-AGG-ID: b_iJjEM_OYe6h1K8qaTZew_1797372377
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1490385eec.0
        for <linux-rt-users@vger.kernel.org>; Tue, 15 Dec 2026 14:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797372377; x=1797977177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oQ3lipf9DwYguxeCbvOHNbsW5mnNflzkma1LsPHtotU=;
        b=Nng8uSjnlCRDjuArLyuCYizmVygQ9zVyNX5Tskzds9wLi3NR0ewj8Fh4reFwrS3udX
         RuFYwP0QlIGsVA0EpNmIBCKRlOaen1pgLMLc3OHufrT1+R6DaaC16ApLu7uJ0xGBvZOs
         f42a5IMYp6I3cTDVl4JcFkp0vuNpxdFbJxTUZOQdNKunASRxqtPEV0s7XPfhWd3vn0+U
         MO/cvMj5Jzvptv8f1MoaFyuohegl0uQoUbe5+52qt4vjRROkM24OOl+BdG8VIU33hgvQ
         LJoBm8XRgpC/4JAJVpM6o2xGknZah6o4Uz8J/pHYHch6fkatlVQEY9c5RAs9kNnSSjgV
         cu7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372377; x=1797977177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oQ3lipf9DwYguxeCbvOHNbsW5mnNflzkma1LsPHtotU=;
        b=s33Xo82ib+3/wM4/N4Z0Zw4cI/otLkUXEzoB2G+xKt4Jmd+0d5NECDjnPK1ekXf1XG
         tSAd07ZVfG25QeEK/+51Hxa2rJK72RamKXZ700VNUhNYzOzLKIK9dVAo0EzWxAkvXvs1
         XA2UfPV+9/QGr+0Y05yy8/2ec6aCzMmLBtjBa/RC3QqkaGuwNLnjJovYu5iJJxDLZL6h
         aAobSnRYQCGKsIJnUzB3N45uUPmMu1VxzPT9fhX5Bhfx5xjqmtkb9VtuIL1lpUjm72Cz
         gXUcNrRwsJ3pgtyQL7fOvJHAjYulQ5EfkyzVVzu60qlvbxcO0bC6GFPWJzpfDY2jmzGE
         ZzaA==
X-Gm-Message-State: AB4q+uFZoG36zr3Y4ZAji/WWn1bSIsuBSq+gcXsJaEiKQKyaHPnSBdXf
	mz6MDqZ9+JlswXxLu3CvxsHhjLEi6BglVmNMr+1MRfKH8RXncGGsRA/vtLxKmZoREqiK2voL8Eu
	+fT7gfJ/d2N6Pl3E1K+pzKT1Nimr1MY1LwooN3C6f4THmjYIBnjmdYs0fjQekF0lUGEp1iEeKKT
	0U
X-Gm-Gg: AZFdTZeRVr05BHAchBylbdeRMqf5RmVm51C7W4dtdbwZa4NlDzRXSZwJAZLN5UF0lTQ
	/OQ5+9Is1NYFuwBp2H5rgQCYmLJzbuweKmQaCWY1T7vU2hcONlf7g/jEEwSJtGn7HZDcRHpXNDX
	8Jedvi6PLQVYAv63BFgKgwULjxE9bYwaYMSvxLulc8SoA09HZipviJI91DVodhIGtebgZEtN20X
	Gmev9wi92vPETmeH2ShS5nQt88Rtcwg9pDAVPR2zpohYa9kv21ktZK6DkrhoUjDmjbEiR5k8HsK
	he9nKezmspyZHJwRrE1TrgGC2W4UR6dSu6TfJV5tNAgxgc/L+xTglcVR4ltHV1iGSrFgMoLQjcN
	VSNXqhER3qhZqc2fKHIFWoQfDCvL2WX7nIEDvsMjSV+mF1db7rbInM0/QXcZdUwsIM69GVZNtje
	4+0xCeqGk+kw==
X-Received: by 2002:a05:7300:3b07:b0:386:b351:d5eb with SMTP id 5a478bee46e88-38a540bd00bmr1041929eec.7.1797372376849;
        Tue, 15 Dec 2026 14:06:16 -0800 (PST)
X-Received: by 2002:a05:7300:3b07:b0:386:b351:d5eb with SMTP id 5a478bee46e88-38a540bd00bmr1041892eec.7.1797372376314;
        Tue, 15 Dec 2026 14:06:16 -0800 (PST)
Received: from luyang-thinkpadp1gen7.redhat.corp ([104.160.227.17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm6907602eec.0.2026.12.15.14.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:06:15 -0800 (PST)
From: Luke Yang <luyang@redhat.com>
To: jkacur@redhat.com
Cc: linux-rt-users@vger.kernel.org,
	Luke Yang <luyang@redhat.com>
Subject: [PATCH 8/8] python-linux-procfs: Fix the license string in procfs/__init__.py
Date: Tue, 15 Dec 2026 17:06:04 -0500
Message-ID: <20261215220604.1322180-9-luyang@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215220604.1322180-1-luyang@redhat.com>
References: <20261215220604.1322180-1-luyang@redhat.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Use GPL-2.0-only to match the SPDX headers and pyproject.toml.

Assisted-By: Claude <noreply@anthropic.com>
Signed-off-by: Luke Yang <luyang@redhat.com>
---
 procfs/__init__.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/procfs/__init__.py b/procfs/__init__.py
index 6deedf4..99ee606 100644
--- a/procfs/__init__.py
+++ b/procfs/__init__.py
@@ -11,7 +11,7 @@ Copyright (c) 2008, 2009  Red Hat Inc.
 Abstractions to extract information from the Linux kernel /proc files.
 """
 __author__ = "Arnaldo Carvalho de Melo <acme@redhat.com>"
-__license__ = "GPLv2 License"
+__license__ = "GPL-2.0-only"
 
 from .procfs import *
 from .utilist import *
-- 
2.56.1

