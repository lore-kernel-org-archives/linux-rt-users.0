Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372376;
	b=vxFkt7ajemQRQ/Tbqs98DMhoZ6l5v2DI9nVuP/GU8xbEe/IiTRkEBJP9Ib+nmeOw+CRU
	 vr7GZ3XEkJxHJpkNxKLNMKMnqXhNrfD21DkrQbkJMlvNqc2Xly4cIJL1np+6lK1ltQx9g
	 3qXoIJdOwc+o1Y1E9Fb/pTdfQ/VEGIqL8khgG29WXR9UbNujyMtO2u+1oIzUnyp+HK4h9
	 d745R6nEpyWZsfEvcHWOPf3NVJM+PYibqhcAMnIvvcnu0Kxz0GUkBUXNf1QcoYNM/of5A
	 /4E3B4PMhpXHCHgwD1DWrK7PCbF9KqnYH+s3mWaQ5BnJJCXNiEYw+OUDVOJy7q4JnyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372376;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e8ReS3bdjSZY25HpmZUEfPVNTnvvZVT1YZXY3Z73bMM=;
	b=EeICfucMizC1FItKrEpOf1C+8JxL78snGPzmkx+JZbw/zZau33bA68bFtjxA/sFNN3fJ
	 FsyYQ/RXZmBjBl3C1OhYtI9hI2DKIW2RpnM02USXKIeMeErPwnr8jpv8Kk3MkwyS2mb+U
	 zRpKqkwvUYeMt9Cc+125w2tUNUnKAomzkDb6uUJFJQVse6+2BNARkB3H1qALHG4QRBZ2N
	 Ngob0+2xjoGqUCkiGknVv8XR5ie7pD9A8zzr8pUUEPS4dqIaIIowVKrHXdkFtvkzp/xV4
	 Zuz2Ps+QbikwQmsWAlQMY4qPT6mqAiWh5CBQ1vBRtGtfT2P3pAIqDpJadJB9zyZrxzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f1TAwZGg;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=V2KhJz08;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF0A606A31F
	for <linux-rt-users@vger.kernel.org>; Tue, 15 Dec 2026 22:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF0A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f1TAwZGg;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=V2KhJz08
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797372375;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e8ReS3bdjSZY25HpmZUEfPVNTnvvZVT1YZXY3Z73bMM=;
	b=f1TAwZGgp2DgSXx3TtPVQVC9p36YXES0UV5rAQQiYbvJPBkeQ61isYnS3BoRRf8f4Qivj4
	R0ZxeuxqxNcpnYI8BN6pktE8inHTZWye42MCfcZlq2LIPFN5K5lxCi9KEKXBowRO+UDywu
	bQzQ1N9LjAi5pW4uTfOyRNTz2Uwy8Dg=
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-644-QX_jONY_M7S4UFRsXu2OAg-1; Tue, 15 Dec 2026 22:06:13 +0000
X-MC-Unique: QX_jONY_M7S4UFRsXu2OAg-1
X-Mimecast-MFC-AGG-ID: QX_jONY_M7S4UFRsXu2OAg_1797372372
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso3185924eec.1
        for <linux-rt-users@vger.kernel.org>; Tue, 15 Dec 2026 14:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797372372; x=1797977172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e8ReS3bdjSZY25HpmZUEfPVNTnvvZVT1YZXY3Z73bMM=;
        b=V2KhJz08VmN6Vw8TqgEY4m0laH1mLTDX1pGq07oy/pmPGXTBf508BkKr43u1z2zoxA
         FSjga5yd/fZ6yRP6bHTJANDUhtPC9RHItzLLwuaXKfn7cvyXVGQqQ1RU17SGxpLqHHW5
         VYxNBu5dGWQ9VB1AVSUFzolIme3DlpAVZ8+Edfn9u1cRIhjLsqBKJwvb7pDFQC8bv91Y
         jv/hOciSnhbDKZQ2ZLok61MLVH1Os9xg6n3Bu4/n5vht95KpzRg6n1WTRXFp002eJ9mO
         JfvYHkhl4FTM3ETA4X61NgjP+4jmI1zOwMO/kReZ8Z+Zwhfv/U6iVw9HMbF+7Jvvc+NK
         G50Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372372; x=1797977172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e8ReS3bdjSZY25HpmZUEfPVNTnvvZVT1YZXY3Z73bMM=;
        b=gUEVJKuWpBb5kSG4Dbajj7M21Kz4nMIqXzpxh9YOPEnyA8qMh5I1d6ebDwjBWMSwJH
         UVt4gKrn/Hy9HSMbOGN//+xKu56ME43edX2IPuZbhhWjqGNkWPHbk1MTsBZr4adz8jfd
         i1r+Q8zE4aVQ9ogAPj4QRddF/PsD8SLBv2JIZGqhsUwQAtIWQYJczIXCYQLik07W6e8M
         +CTa6xDB7zeXv1X1Wkk295cKKcIvs4cbqbLFYep5eaI2v9/5d12Xyn9abm0u5x5J868c
         inMnt3sKm33as/jL1/aZ+7hGfpGZqK3+o+WVLk8LV4JBVNCuvr3pjeSnkPKG0nFdEHp4
         FWeg==
X-Gm-Message-State: AB4q+uEDz5QwQTltVwUtVOvMie0dbZkArDNMoUTWu8baMbSsZzYjhBCV
	XgfepNTj9IbNHFpKknEq23iZYfivsm0DHuxkMyY/DVjUzIWQxF8rb1elal/vk5gqijE0C+c02ZG
	SOznQFXveHxwcjkQQ7G15rCebCd5xfUezsS09Wj79QjgrGFwedT/nB4iH1jab3yqKc8FidKLRtg
	VN
X-Gm-Gg: AZFdTZdqtK3tGCuGrUveQwmIwAx+9yJYMOi9lUbYXWv1YSaIrfzK/KmCzvulytFeshc
	27OPSZ+wDzATHRSBhlj5H7osBz+fW3mQMbniRy9sfabqfplg5qlT3PFL3bEPNMHI93Am0QylJD6
	OKqsH+DAm6YVGgnJAvX0SoTYVvQdg7zKnwjAU3MhumowYAq/B9FitI+y5Q2H0KOrIJ7o6QZ1E1p
	f375yRZWsZpkMz0bgkEZvFFzZACpNyZOB5Z5UFsSX/ncdI5HfytbMiyWJV0cVsO/29DkTovtpco
	NFV/CgHFB2DQOkSl8QkbNpBJkW47z1O1fHW94HK8tq8h0MQVpZn0cUVPIRXNtdEQo05Z0BVgaK7
	udr4AujE+o9paGFm5wsanvsGKljDTQHF6VT2gY3AAxXb6wpemqlkYqvLg30ZIQecOeUnZvH8nUF
	TkmuFRTURhVQ==
X-Received: by 2002:a05:693c:2d96:b0:389:ef33:6483 with SMTP id 5a478bee46e88-38a546e49ffmr854229eec.26.1797372371925;
        Tue, 15 Dec 2026 14:06:11 -0800 (PST)
X-Received: by 2002:a05:693c:2d96:b0:389:ef33:6483 with SMTP id 5a478bee46e88-38a546e49ffmr854182eec.26.1797372371314;
        Tue, 15 Dec 2026 14:06:11 -0800 (PST)
Received: from luyang-thinkpadp1gen7.redhat.corp ([104.160.227.17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm6907602eec.0.2026.12.15.14.06.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:06:10 -0800 (PST)
From: Luke Yang <luyang@redhat.com>
To: jkacur@redhat.com
Cc: linux-rt-users@vger.kernel.org,
	Luke Yang <luyang@redhat.com>
Subject: [PATCH 4/8] python-linux-procfs: Remove dead code from setup.py
Date: Tue, 15 Dec 2026 17:06:00 -0500
Message-ID: <20261215220604.1322180-5-luyang@redhat.com>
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

setup.py computed SCHEME and PYTHONLIB but never used them. Remove
those lines and related imports (sysconfig, relpath).

Also change the shebang from #!/usr/bin/python to
#!/usr/bin/python3, matching the other scripts in the repo.

Assisted-By: Claude <noreply@anthropic.com>
Signed-off-by: Luke Yang <luyang@redhat.com>
---
 setup.py | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/setup.py b/setup.py
index d048571..223c538 100644
--- a/setup.py
+++ b/setup.py
@@ -1,4 +1,4 @@
-#!/usr/bin/python
+#!/usr/bin/python3
 # SPDX-License-Identifier: GPL-2.0-only
 #
 # setup.py - Legacy setup script for older distributions
@@ -10,20 +10,12 @@
 # IMPORTANT: Keep this file in sync with pyproject.toml
 
 import os
-from os.path import isfile, relpath
-import sysconfig
+from os.path import isfile
 from setuptools import setup, find_packages
 
 if isfile("MANIFEST"):
     os.unlink("MANIFEST")
 
-SCHEME = 'rpm_prefix'
-if not SCHEME in sysconfig.get_scheme_names():
-    SCHEME = 'posix_prefix'
-
-# Get PYTHONLIB with no prefix so --prefix installs work.
-PYTHONLIB = relpath(sysconfig.get_path('platlib', SCHEME), '/usr')
-
 setup(
     name="python-linux-procfs",
     version="0.7.4",
-- 
2.56.1

