Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372381;
	b=HrlG42zKcWsVUewgt4AfD5FnfaLKAo7bXTnNj81FmgNBMTNIrnhdeLcd4CjHQW1VtHau
	 1hNzHBX3isNP23i8M/CWorVTiv3I4nCn2oS+pMPHwBybDgUhftQMsvYD4InqP9h98b/ZS
	 /DLiCO0KrTCz4wSAeDqTxHvSaRbN7RSISrGLWPPdXGKSY0muHDvHW9H99euHBGjj5dZi1
	 HE6HE0HidvMU7O7IDjhfvjmriiQRPOaE+dX7W2a8Gqra0KIRhswUNkEL1zcnMsqni+d4F
	 0x1hOUXSqTT0j/o2zJU2+SYeZthwZLdYP4zAFiQCKaEwlSJjsbCtAYOgCPLUg345PuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372381;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5GQTvFrKWdJQgV4MiMNPCBvvPbI6pzxwY2Vt5HSFmq4=;
	b=3MKnMrJ/fagJnLLMONrHkiSC8JJJv/Oz6xz1ru5v8lAbaYTqUh8qE1QDxvqEPPFt7YM6
	 ytPBaaSNN/SN7LTRQ8aHr+Tgd5nbL9S5YgCCTEvc2ciRpYbGl8j2TzUgfEWBv4b6n4xbc
	 HAyFQwAQg1sBeWLcPVKAZa5W/M/fQM90i/rbH0Ucem+cD56yQN7yLFqBjyenMVDVK/fwt
	 1qDPc/Hm4V816WlFmtgEWAps/BWx9Z+mMCuP55vuoJ/z4lgWFLRhVYx3/bEuLf+SrC9vr
	 uoROR1SZ1mHSGLLizLy4GNkzz1RmY8PUWzQsmc5QaSDydmQo97xJtgwWfM5a7ZZd/2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cBjeQjm8;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="IgiAjrr/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F946606A31D
	for <linux-rt-users@vger.kernel.org>; Tue, 15 Dec 2026 22:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F946606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cBjeQjm8;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IgiAjrr/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797372379;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5GQTvFrKWdJQgV4MiMNPCBvvPbI6pzxwY2Vt5HSFmq4=;
	b=cBjeQjm87rCFwyAQnYArzj6UPBehRFBTf0c6Fm4nSRjawhAou4te5/hJuAF9Wh7AgPvth+
	nLtzmkH/0bfh3M0UmSYsbVwWCkUztLXkfxozEG3bavrx5W1QNrQc1cFLqURDc0ub3qBTtt
	GVWqAzd7B72GCk6RfIhSSZMZmpW8cEE=
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-678-QB4aTUDyOM6J52tHMdNCuw-1; Tue, 15 Dec 2026 22:06:17 +0000
X-MC-Unique: QB4aTUDyOM6J52tHMdNCuw-1
X-Mimecast-MFC-AGG-ID: QB4aTUDyOM6J52tHMdNCuw_1797372376
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a489564e1so872976eec.0
        for <linux-rt-users@vger.kernel.org>; Tue, 15 Dec 2026 14:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797372376; x=1797977176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5GQTvFrKWdJQgV4MiMNPCBvvPbI6pzxwY2Vt5HSFmq4=;
        b=IgiAjrr/vcfp/+LNZFGg3jHA0mX4/J+Gx7Ntl1yh9v/+EKxI3+O5oS6PnoQ9u88U6C
         LnbXYGQmTfbEm7P3S3OXms/UrIA4o4aSXsURCCzzFL1v9BdfIqoYwXvZ2TavSpOpd92W
         RKUSqkq/5YD211dauht9eaGWk+DpKtTW+f3TDuth06awKIVN6HLAFWQide//suUiHVPM
         imaR+BC2o6CSer8MSdMk6+HWCqwdwZkWOpqF5PJsRoeIu6W7tLLLUcCI2eCT/x2yK0Ix
         utXMKMteoLs9OsKLZ7NpOhQUgzj0/x0VCK6PVnYzCkMOJ9MNgxc9pHyOMHfgDtoEMZw3
         3LOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372376; x=1797977176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5GQTvFrKWdJQgV4MiMNPCBvvPbI6pzxwY2Vt5HSFmq4=;
        b=fpAYzVC1B/SEiwDZvG/W4jg+hCZ3qVBasGO4vskd8fVknU/wxE0x3IdipA3tIe+dKG
         HyBrtfS+tgEuERMPha8I8uzxPo1nKD/9G70BCS5Zw4dL1KhpH9Fszj+d5G3kLPl8YIdg
         eUYcFtE/V2iEIdjQvAxJsyZ8w8foqEkr9nEEXrNaZwiujwpWW+Okntqgjjr4F5gJ34y8
         MYTxiydtWuHQhgC5nT7G2cdv38eIupBTYH4pLkx7xksrwuoOEVAHlwjCezDGIIzhWWyi
         iGtfoO5pclCpymR1up5BPq1JwAvri6x3Ar+cx/k1sYs3XXhVmX/TeuGrgKvnrA7M0XqF
         eJzQ==
X-Gm-Message-State: AB4q+uFBCsHhOpyTKmWLYsPH//U6g695xX/itAsHZpztSOWQnGDa+wAg
	UOMieUG5KL9Szyhi04JRxzfCLx7nG9eUbVvYwmX2zEh75BPR+J1c5khjlj3hHmkC/UGKmjzkSqb
	Y2FdApzpwOuEOIdYPpUaToU0d7u/AJcVRhyEWKBNZ9CYYPo6tdHHKJGpB5ZQ7PMeL0STUWqFQ2j
	kw
X-Gm-Gg: AZFdTZfrjKmBef64ClIHnEEeuMavRPxRESEcT+rpVR7DNhnZgx59ypcFprEb3TCo74s
	VD2OMpERM5MQSkrOOYJVWCMUY6ympaKnqQQQnPckPzJVR9HkwRFFdkQrEq+A24byVov7lyQzZ+u
	rJZD7H8zSUp41oGsdEVZ39wz94mQw8TLb48YRwoM5/86zO3FSNFBmX/XuAdLG5d0MEVRWMC14Ms
	KxyrjptLPIah77ykGz4uyfVxla9wnEGFo3QJHGFsj/yhLsfeisLm3ntsmq6BmANWoi1xpX36Pg7
	PYII92gssYhfULTCcNuB3sGaiN1FUPJm7RyHszXc57xvuZ5FnUSGB4qeN+GyeR7x2HXxsluLoSs
	XXidtRxHZEddcNBHTgba0vvhSLKIxWTEhl37KWuZCIoY4T/hnP/ZhnIapPDNAK4Wv5SVb4A6qW7
	PV+vyO7It3kw==
X-Received: by 2002:a05:7300:72c7:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-38a5446d5b7mr879650eec.32.1797372375615;
        Tue, 15 Dec 2026 14:06:15 -0800 (PST)
X-Received: by 2002:a05:7300:72c7:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-38a5446d5b7mr879619eec.32.1797372375032;
        Tue, 15 Dec 2026 14:06:15 -0800 (PST)
Received: from luyang-thinkpadp1gen7.redhat.corp ([104.160.227.17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm6907602eec.0.2026.12.15.14.06.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:06:14 -0800 (PST)
From: Luke Yang <luyang@redhat.com>
To: jkacur@redhat.com
Cc: linux-rt-users@vger.kernel.org,
	Luke Yang <luyang@redhat.com>
Subject: [PATCH 7/8] python-linux-procfs: Fix the Python 2 syntax in docstrings
Date: Tue, 15 Dec 2026 17:06:03 -0500
Message-ID: <20261215220604.1322180-8-luyang@redhat.com>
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

The docstring examples in procfs/procfs.py use the Python 2 print
statement (print p.keys()), which is a syntax error on Python 3.
Change them to print(...).

Assisted-By: Claude <noreply@anthropic.com>
Signed-off-by: Luke Yang <luyang@redhat.com>
---
 procfs/procfs.py | 58 ++++++++++++++++++++++++------------------------
 1 file changed, 29 insertions(+), 29 deletions(-)

diff --git a/procfs/procfs.py b/procfs/procfs.py
index acb2053..0e067b1 100755
--- a/procfs/procfs.py
+++ b/procfs/procfs.py
@@ -48,16 +48,16 @@ class pidstat:
     dictionary, e.g.:
 
         >>> p = procfs.pidstat(1)
-        >>> print p.keys()
+        >>> print(p.keys())
         ['majflt', 'rss', 'cnswap', 'cstime', 'pid', 'session', 'startstack', 'startcode', 'cmajflt', 'blocked', 'exit_signal', 'minflt', 'nswap', 'environ', 'priority', 'state', 'delayacct_blkio_ticks', 'policy', 'rt_priority', 'ppid', 'nice', 'cutime', 'endcode', 'wchan', 'num_threads', 'sigcatch', 'comm', 'stime', 'sigignore', 'tty_nr', 'kstkeip', 'utime', 'tpgid', 'itrealvalue', 'kstkesp', 'rlim', 'signal', 'pgrp', 'flags', 'starttime', 'cminflt', 'vsize', 'processor']
 
        And then access the various process properties using it as a dictionary:
 
-        >>> print p['comm']
+        >>> print(p['comm'])
         systemd
-        >>> print p['priority']
+        >>> print(p['priority'])
         20
-        >>> print p['state']
+        >>> print(p['state'])
         S
 
        Please refer to the 'procfs(5)' man page, by using:
@@ -258,19 +258,19 @@ class pidstatus:
 
         >>> import procfs
         >>> p = procfs.pidstatus(1)
-        >>> print p.keys()
+        >>> print(p.keys())
         ['VmExe', 'CapBnd', 'NSpgid', 'Tgid', 'NSpid', 'VmSize', 'VmPMD', 'ShdPnd', 'State', 'Gid', 'nonvoluntary_ctxt_switches', 'SigIgn', 'VmStk', 'VmData', 'SigCgt', 'CapEff', 'VmPTE', 'Groups', 'NStgid', 'Threads', 'PPid', 'VmHWM', 'NSsid', 'VmSwap', 'Name', 'SigBlk', 'Mems_allowed_list', 'VmPeak', 'Ngid', 'VmLck', 'SigQ', 'VmPin', 'Mems_allowed', 'CapPrm', 'Seccomp', 'VmLib', 'Cpus_allowed', 'Uid', 'SigPnd', 'Pid', 'Cpus_allowed_list', 'TracerPid', 'CapInh', 'voluntary_ctxt_switches', 'VmRSS', 'FDSize']
-        >>> print p["Pid"]
+        >>> print(p["Pid"])
         1
-        >>> print p["Threads"]
+        >>> print(p["Threads"])
         1
-        >>> print p["VmExe"]
+        >>> print(p["VmExe"])
         1248 kB
-        >>> print p["Cpus_allowed"]
+        >>> print(p["Cpus_allowed"])
         f
-        >>> print p["SigQ"]
+        >>> print(p["SigQ"])
         0/30698
-        >>> print p["VmPeak"]
+        >>> print(p["VmPeak"])
         320300 kB
         >>>
 
@@ -402,17 +402,17 @@ class process:
         >>> all_processes = procfs.pidstats()
         >>> firefox_pid = all_processes.find_by_name("firefox")
         >>> firefox_process = all_processes[firefox_pid[0]]
-        >>> print firefox_process["environ"]["PWD"]
+        >>> print(firefox_process["environ"]["PWD"])
         /home/acme
-        >>> print len(firefox_process.environ.keys())
+        >>> print(len(firefox_process.environ.keys()))
         66
-        >>> print firefox_process["environ"]["SHELL"]
+        >>> print(firefox_process["environ"]["SHELL"])
         /bin/bash
-        >>> print firefox_process["environ"]["USERNAME"]
+        >>> print(firefox_process["environ"]["USERNAME"])
         acme
-        >>> print firefox_process["environ"]["HOME"]
+        >>> print(firefox_process["environ"]["HOME"])
         /home/acme
-        >>> print firefox_process["environ"]["MAIL"]
+        >>> print(firefox_process["environ"]["MAIL"])
         /var/spool/mail/acme
         >>>
         """
@@ -610,10 +610,10 @@ class interrupts:
     >>> import procfs
     >>> interrupts = procfs.interrupts()
     >>> thunderbolt_irq = interrupts.find_by_user("thunderbolt")
-    >>> print thunderbolt_irq
+    >>> print(thunderbolt_irq)
     34
     >>> thunderbolt = interrupts[thunderbolt_irq]
-    >>> print thunderbolt
+    >>> print(thunderbolt)
     {'affinity': [0, 1, 2, 3], 'type': 'PCI-MSI', 'cpu': [3495, 0, 81, 0], 'users': ['thunderbolt']}
     >>>
     """
@@ -693,10 +693,10 @@ class interrupts:
         >>> import procfs
         >>> interrupts = procfs.interrupts()
         >>> thunderbolt_irq = interrupts.find_by_user("thunderbolt")
-        >>> print thunderbolt_irq
+        >>> print(thunderbolt_irq)
         34
         >>> thunderbolt = interrupts[thunderbolt_irq]
-        >>> print thunderbolt
+        >>> print(thunderbolt)
         {'affinity': [0, 1, 2, 3], 'type': 'PCI-MSI', 'cpu': [3495, 0, 81, 0], 'users': ['thunderbolt']}
         >>>
         """
@@ -716,9 +716,9 @@ class interrupts:
         >>> import re
         >>> interrupts = procfs.interrupts()
         >>> usb_controllers = interrupts.find_by_user_regex(re.compile(".*hcd"))
-        >>> print usb_controllers
+        >>> print(usb_controllers)
         ['22', '23', '31']
-        >>> print [ interrupts[irq]["users"] for irq in usb_controllers ]
+        >>> print([ interrupts[irq]["users"] for irq in usb_controllers ])
         [['ehci_hcd:usb4'], ['ehci_hcd:usb3'], ['xhci_hcd']]
         >>>
         """
@@ -746,9 +746,9 @@ class cmdline:
     E.g.:
     >>> import procfs
     >>> kcmd = procfs.cmdline()
-    >>> print kcmd.keys()
+    >>> print(kcmd.keys())
     ['LANG', 'BOOT_IMAGE', 'quiet', 'rhgb', 'rd.lvm.lv', 'ro', 'root']
-    >>> print kcmd["BOOT_IMAGE"]
+    >>> print(kcmd["BOOT_IMAGE"])
     /vmlinuz-4.3.0-rc1+
     >>>
     """
@@ -791,22 +791,22 @@ class cpuinfo:
     Using this class one can obtain the number of CPUs in a system:
 
       >>> cpus = procfs.cpuinfo()
-          >>> print cpus.nr_cpus
+          >>> print(cpus.nr_cpus)
           4
 
     It is also possible to figure out aspects of the CPU topology, such as
     how many CPU physical sockets exists, i.e. groups of CPUs sharing
     components such as CPU memory caches:
 
-      >>> print len(cpus.sockets)
+      >>> print(len(cpus.sockets))
       1
 
     Additionally dictionary with information common to all CPUs in the system
     is available:
 
-      >>> print cpus["model name"]
+      >>> print(cpus["model name"])
           Intel(R) Core(TM) i7-3667U CPU @ 2.00GHz
-          >>> print cpus["cache size"]
+          >>> print(cpus["cache size"])
           4096 KB
           >>>
     """
-- 
2.56.1

