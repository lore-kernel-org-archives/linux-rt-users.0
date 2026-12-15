Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372372;
	b=pvcWcA2MVwxnwOwcP+EtQxXmZpyzVXa6wcZlGtZ3I2yxTIn6vhc1Azw8Jwoiry45OCO8
	 sDyxqwTv863wSfHZ8Kd2OOCf6q1/GjvRcLcb4kO1NIferw7bVNGY9DgrcaZSnnDNN8h5H
	 XCPh6MiOFz6+NWzcWoRrsBZQ+MQFDIYKBDgCqhBs0jqXm4ZYOO0phEcDcdGPcE3svs7iE
	 xMSmR/Dwxai0Wlayvsx+TYg/FsglP04i4r7DwdOzk30wmTSAZp1MYeQqWFdER3t0Hfd9s
	 n40XcuJqkaPwCrwvuGkO4bQ0gI9M0a1cTn4kImkyCL3dMIVNe3IYDMtbAvpzbC9ZHvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372372;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3tT7WmJjSKvucCp4d6bjyGrnkSZDKI3jQ/Bq4jgjV30=;
	b=SJ2EhzOHOUOmTEPphv8JsueyZMSPWfe4Qj1lRn9AFZj/CC894ax0ro9/SDRNq0vfDJjj
	 4Lrx/rrxri6yTD0ooRRjMUqyxbG6d0QsDDkOmDY8JYq3f//kOxfx8GqMrfg0pwS6rIVlV
	 CP+geRrJdDAgwheyseBszdR+UyLAJcQQv9ZDHFYGnrAQ3E+6zbdMz6lHhcRAOnSpiHnja
	 TKMh8WNocQM5k3N+81nLIDlTMRay2tSM5W/X/gHek85HkcYixt/aTWMXuRhsMlhAtl8YW
	 RxJkCJ8YPYsGR2ZTlEr8sdXc8zaNqvBg5/R8VRTMGmLcndOyrBlwN7LtWpkqWc1gmYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G5XZlmim;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=eZp3JAzT;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D70606A31D
	for <linux-rt-users@vger.kernel.org>; Tue, 15 Dec 2026 22:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1D70606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G5XZlmim;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=eZp3JAzT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797372370;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=3tT7WmJjSKvucCp4d6bjyGrnkSZDKI3jQ/Bq4jgjV30=;
	b=G5XZlmimbSSPFd/nckpz8Npg79J0+FYFW4Es6658Wzpw/iNApLs/MQWziXt9NmlLB8fgGg
	+Qsh67KuuKjo2Aq3eeZ0DVPoHnrsU7QaQ+m9hTNcE/EB5t/NKqvbGS3pqdBjDYQTE+Pi1A
	8icGgyQ1c4NUKU+0v4ZUrXMtWpd1l9g=
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-554-RFjnZ4zKODayR4rDWssqig-1; Tue, 15 Dec 2026 22:06:08 +0000
X-MC-Unique: RFjnZ4zKODayR4rDWssqig-1
X-Mimecast-MFC-AGG-ID: RFjnZ4zKODayR4rDWssqig_1797372367
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a65fca25so1578146eec.0
        for <linux-rt-users@vger.kernel.org>; Tue, 15 Dec 2026 14:06:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797372367; x=1797977167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3tT7WmJjSKvucCp4d6bjyGrnkSZDKI3jQ/Bq4jgjV30=;
        b=eZp3JAzTcPpOHMjTuALfxqDNfj6/okcjr6dSTegRhRoyQWXrIKPEhKUz4kM6ZOenn3
         WbJXON7QBMWuvMHEJxo78gxq9mR0FaEqYMxJs2nDsOlcKuCWRmYZUuU+zgL/EkPTvNBc
         cbQROEebbTHNqBhP4AI0toHtudAYtLwtBEXt6KonjvvjT6c8EFb9qZmD2PHePm1fI3pR
         kwadYi/35gdvvv/NbhPgSxc8wmDtAp73JBYUz9xWsr1o21GfLpHanyQR7XJJBFacFQPH
         6DqZ38h3ce0vk0pjGKCaHPUhMXNO44uCwFsLY4NeSXuxLSiHKJXAyz+d2Msb08/y76ol
         juUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372367; x=1797977167;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3tT7WmJjSKvucCp4d6bjyGrnkSZDKI3jQ/Bq4jgjV30=;
        b=blH9XKRTrwwSDTvU9QCHZb6yJdsHzq89IKbFY5yzKrVUYRbGpy817yhycjHGQg1YlR
         nRLtwwuYqvAPG60peWF5zNk3aRtJpigFAqKhIIB10e6Dle4087+Led29gzO0qgwXGKRv
         141YNidnB74vVPa14kVhEVwERmivDkTzfy8jQ3aun4sCi5QlJMbSC1Axj8mNgeHz7wcC
         jIWa5+uTc74qxK5z9FY3nW24bGnkA7X/Up05kGAbYJAoR1iQIX2h6Xgz3EGqXQCIVdC/
         //5iMc0baYnjt5r3+P6tSc800ol6d6AI7cjjMVy5eSOCiGHvtyAlPnw5gsXGyStYnVNm
         2kgg==
X-Gm-Message-State: AB4q+uEFqB/sVHkeFHEQEmyxxwW1VQlPzL6cdJ/KnG38gDZdd9b5NLMN
	Kn/kKeSjYWbc8FfC/X7lC/I2mD0heMIBpsCpSo63DY840mURLnTJfLHQoLHsgWxFVcWgtdjX19e
	Fp10oNQ5Hs/7NcHSQtkziznOjAijhlPzXJCXvESCYUIhiMQiqQQWQPiOfZveIInrwoo+X
X-Gm-Gg: AZFdTZfWgQWrC9pUHMa63l+gBTSNfJ3NQMgx77o4CbrYLUxKDTjauQgSJwNmb5Nmnqr
	M5T41yQQYa7ZFmfzn2Pg4JE1VnAW42fxhE9pJ3asR/sAq+mOZw83waq0NQeCdTUpfwaVRkif1fZ
	cu3U5U/CZDB0J28EPp1C9OrQBtBI6LD17leQIiYojIfzpv13G6Wo2LP5nl3atLLFmXOA3vHt/3I
	yw4gHK8tw7TU2OZCZFlIKBVETXIg/lkRvmNDk9RieUwpbqwu7SnDFnd6TfnW9mqXOG+J5sEPvMS
	se7C2P+eESipJg6LN2j0E8hoALyxn5S7mdD3xtHIyW559SQtYrmqdYjhqIp9IcLLJrfoH4PgbP6
	9rgt8J/RlEJv3kbgBNXXy82EthFBpdxiBhpxtdUC23Un4zttes45lBgkPR+PmfGQ3/smSFF65xV
	k89PxrCDt9lw==
X-Received: by 2002:a05:7300:2d08:b0:386:c6dd:261e with SMTP id 5a478bee46e88-38a54337a0amr1041897eec.19.1797372366887;
        Tue, 15 Dec 2026 14:06:06 -0800 (PST)
X-Received: by 2002:a05:7300:2d08:b0:386:c6dd:261e with SMTP id 5a478bee46e88-38a54337a0amr1041857eec.19.1797372366376;
        Tue, 15 Dec 2026 14:06:06 -0800 (PST)
Received: from luyang-thinkpadp1gen7.redhat.corp ([104.160.227.17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm6907602eec.0.2026.12.15.14.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:06:05 -0800 (PST)
From: Luke Yang <luyang@redhat.com>
To: jkacur@redhat.com
Cc: linux-rt-users@vger.kernel.org,
	Luke Yang <luyang@redhat.com>
Subject: [PATCH 0/8] python-linux-procfs: Packaging and documentation cleanups
Date: Tue, 15 Dec 2026 17:05:56 -0500
Message-ID: <20261215220604.1322180-1-luyang@redhat.com>
X-Mailer: git-send-email 2.56.1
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

A series of small, independent cleanups for the packaging and
developer-facing surface of the project: a README that pyproject.toml
already declares, the stale MANIFEST, build output in git status,
dead code in setup.py, a make test target, the Python 3.9 baseline
for RHEL 9, Python 2 print syntax in the docstrings, and the license
string in procfs/__init__.py.

The 3.9 baseline was verified in a RHEL 9 container: setup.py build
and the test suite pass on Python 3.9.

Luke Yang (8):
  python-linux-procfs: Add a README.md
  python-linux-procfs: Remove the stale MANIFEST file
  python-linux-procfs: Ignore and clean build output
  python-linux-procfs: Remove dead code from setup.py
  python-linux-procfs: Add a make test target
  python-linux-procfs: Support the Python 3.9 baseline
  python-linux-procfs: Fix the Python 2 syntax in docstrings
  python-linux-procfs: Fix the license string in procfs/__init__.py

 .gitignore         |  3 +++
 MANIFEST           |  7 ------
 Makefile           |  5 ++++
 README.md          | 54 ++++++++++++++++++++++++++++++++++++++++++
 procfs/__init__.py |  2 +-
 procfs/procfs.py   | 58 +++++++++++++++++++++++-----------------------
 pyproject.toml     |  3 ++-
 setup.py           | 13 +++--------
 8 files changed, 97 insertions(+), 48 deletions(-)
 delete mode 100644 MANIFEST
 create mode 100644 README.md

-- 
2.56.1

